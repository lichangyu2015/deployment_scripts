#!/usr/bin/env python
# -*- coding: utf-8 -*-
import os
import sys
import tempfile
import shutil
import subprocess
import unittest

BASE_DIR = os.path.dirname(os.path.abspath(__file__))
APP_DIR = os.path.abspath(os.path.join(BASE_DIR, '..'))
SCRIPTS_DIR = os.path.join(APP_DIR, 'scripts')


class TestInstallAndRootBehavior(unittest.TestCase):
    def setUp(self):
        self.tmpdir = tempfile.mkdtemp()
        self.assets = os.path.join(self.tmpdir, 'assets')
        self.base = os.path.join(self.tmpdir, 'base')
        for d in (self.assets, self.base):
            if not os.path.exists(d):
                os.makedirs(d)

        # 构造最小可部署资产：message_distribution 与 control_script（带一层嵌套以触发扁平化）
        md = os.path.join(self.assets, 'message_distribution')
        cs = os.path.join(self.assets, 'control_script')
        cs_nested = os.path.join(cs, 'control_script')
        for d in (md, cs_nested):
            if not os.path.exists(d):
                os.makedirs(d)
        with open(os.path.join(md, 'new.txt'), 'w') as f:
            f.write('new-md')
        with open(os.path.join(cs_nested, 'inner.txt'), 'w') as f:
            f.write('inner-cs')

        # 生成配置文件（使用绝对路径，避免交互确认）
        self.cfg = os.path.join(self.tmpdir, 'hosts.ini')
        with open(self.cfg, 'w') as cfg:
            cfg.write('[all:vars]\n')
            cfg.write('base_dir={0}\n'.format(self.base))
            cfg.write('source_file={0}\n'.format(self.assets))
            cfg.write('enable_message_manage_server=false\n')
            cfg.write('enable_miniinfo=false\n')
            cfg.write('enable_minimanage=false\n')
            cfg.write('enable_message_distribution=true\n')
            cfg.write('enable_control_script=true\n')
            cfg.write('enable_collection=false\n')
            cfg.write('enable_nginx=false\n')
            cfg.write('enable_simulateTrade=false\n')
            cfg.write('message_distribution_install_path=message_distribution\n')
            cfg.write('control_script_install_path=control_script\n')

    def tearDown(self):
        shutil.rmtree(self.tmpdir, ignore_errors=True)

    def _run_external(self, python_cmd, extra_env=None):
        """在子进程中运行 deploy_app.py 并返回 (code, stdout, stderr)。"""
        env = os.environ.copy()
        if extra_env:
            env.update(extra_env)
        script_path = os.path.join(SCRIPTS_DIR, 'deploy_app.py')
        # 使用参数列表避免 Windows 下空格路径转义问题
        cmd = [python_cmd, '-u', script_path, '--config', self.cfg, '--mode', 'full']
        proc = subprocess.Popen(
            cmd,
            shell=False,
            cwd=APP_DIR,
            stdout=subprocess.PIPE,
            stderr=subprocess.PIPE,
            env=env
        )
        out, err = proc.communicate()
        # 兼容 Python2 返回字节的情况
        try:
            out = out.decode('utf-8', errors='ignore')
            err = err.decode('utf-8', errors='ignore')
        except Exception:
            pass
        return proc.returncode, out, err

    def test_python3_runs_success(self):
        """使用当前 Python3 运行部署脚本应成功。"""
        code, out, err = self._run_external(sys.executable)
        self.assertEqual(code, 0, msg=err)
        # 成功提示存在
        self.assertIn('已选择：全量部署', out)
        self.assertIn('✅ 执行成功！', out)

    def test_python2_runs_success_if_available(self):
        """在存在 Python2 解释器时，运行部署脚本应成功；否则跳过。"""
        # 优先尝试 python2；回退尝试 python
        candidates = ['python2', 'python']
        py2_cmd = None
        for c in candidates:
            try:
                ver_proc = subprocess.Popen(
                    '{0} --version'.format(c), shell=True,
                    stdout=subprocess.PIPE, stderr=subprocess.PIPE
                )
                v_out, v_err = ver_proc.communicate()
                v_txt = (v_out or v_err or b'').decode('utf-8', errors='ignore').lower()
                if 'python 2' in v_txt:
                    py2_cmd = c
                    break
            except Exception:
                continue

        if not py2_cmd:
            self.skipTest('未检测到可用的 Python2 解释器，跳过此测试')

        code, out, err = self._run_external(py2_cmd)
        self.assertEqual(code, 0, msg=err)
        self.assertIn('已选择：全量部署', out)
        self.assertIn('✅ 执行成功！', out)

    def test_root_run_exits_and_install_sh_has_warnings(self):
        """模拟 root 用户运行：Python脚本退出并输出错误；install.sh 包含预期警告文案。"""
        # 1) 子进程设置用户名为 root，Python 脚本应退出
        code, out, err = self._run_external(sys.executable, extra_env={'USERNAME': 'root', 'USER': 'root'})
        self.assertNotEqual(code, 0)
        # Python脚本的错误提示
        self.assertIn('禁止使用 root 用户运行', out + err)

        # 2) 静态校验 install.sh 的 root 警告文案
        install_sh = os.path.join(APP_DIR, 'install.sh')
        self.assertTrue(os.path.exists(install_sh), msg='install.sh 不存在')
        try:
            import io
            with io.open(install_sh, 'r', encoding='utf-8') as f:
                content = f.read()
        except Exception:
            with open(install_sh, 'rb') as f:
                content = f.read()
            try:
                content = content.decode('utf-8', errors='ignore')
            except Exception:
                content = str(content)
        self.assertIn('print_warning "检测到当前使用 root 用户运行。"', content)
        self.assertIn('print_warning "建议使用业务用户（如 dfitc）运行此脚本，以避免文件权限混乱。"', content)
        # 检查退出语句存在（确保阻断）
        self.assertIn('exit 1', content)

    def test_multi_users_isolation(self):
        """两个不同用户分别运行部署脚本，互不影响各自的输出目录。"""
        # 用户A的资产与配置
        assets_a = os.path.join(self.tmpdir, 'assets_a')
        base_a = os.path.join(self.tmpdir, 'base_a')
        os.makedirs(os.path.join(assets_a, 'message_distribution'), exist_ok=True)
        with open(os.path.join(assets_a, 'message_distribution', 'marker.txt'), 'w') as f:
            f.write('from-user-A')
        cfg_a = os.path.join(self.tmpdir, 'hosts_a.ini')
        with open(cfg_a, 'w') as cfg:
            cfg.write('[all:vars]\n')
            cfg.write('base_dir={0}\n'.format(base_a))
            cfg.write('source_file={0}\n'.format(assets_a))
            cfg.write('enable_message_distribution=true\n')
            cfg.write('message_distribution_install_path=message_distribution\n')

        # 用户B的资产与配置
        assets_b = os.path.join(self.tmpdir, 'assets_b')
        base_b = os.path.join(self.tmpdir, 'base_b')
        os.makedirs(os.path.join(assets_b, 'message_distribution'), exist_ok=True)
        with open(os.path.join(assets_b, 'message_distribution', 'marker.txt'), 'w') as f:
            f.write('from-user-B')
        cfg_b = os.path.join(self.tmpdir, 'hosts_b.ini')
        with open(cfg_b, 'w') as cfg:
            cfg.write('[all:vars]\n')
            cfg.write('base_dir={0}\n'.format(base_b))
            cfg.write('source_file={0}\n'.format(assets_b))
            cfg.write('enable_message_distribution=true\n')
            cfg.write('message_distribution_install_path=message_distribution\n')

        # 依次以不同“用户”运行
        code_a, out_a, err_a = self._run_external(sys.executable, extra_env={'USERNAME': 'userA', 'USER': 'userA'})
        self.assertEqual(code_a, 0, msg=err_a)
        code_b, out_b, err_b = self._run_external(sys.executable, extra_env={'USERNAME': 'userB', 'USER': 'userB'})
        self.assertEqual(code_b, 0, msg=err_b)

        # 从输出中提取安装路径，避免不同平台路径差异
        import re
        def extract_install_path(output):
            m = None
            for line in output.splitlines():
                if '复制组件文件到安装目录:' in line:
                    m = line
            if not m:
                return None
            p = re.split(r'复制组件文件到安装目录:\s*', m)[-1].strip()
            return p

        install_a = extract_install_path(out_a)
        install_b = extract_install_path(out_b)
        if install_a is None:
            install_a = os.path.join(base_a, 'message_distribution')
        if install_b is None:
            install_b = os.path.join(base_b, 'message_distribution')

        with open(os.path.join(install_a, 'marker.txt'), 'r') as f:
            self.assertEqual(f.read(), 'from-user-A')
        with open(os.path.join(install_b, 'marker.txt'), 'r') as f:
            self.assertEqual(f.read(), 'from-user-B')


if __name__ == '__main__':
    unittest.main()
