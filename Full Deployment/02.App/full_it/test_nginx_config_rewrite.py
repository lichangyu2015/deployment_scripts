#!/usr/bin/env python
# -*- coding: utf-8 -*-
import os
import shutil
import tempfile
import unittest
import sys

BASE_DIR = os.path.dirname(os.path.abspath(__file__))
APP_DIR = os.path.abspath(os.path.join(BASE_DIR, '..'))
SCRIPTS_DIR = os.path.join(APP_DIR, 'scripts')
if SCRIPTS_DIR not in sys.path:
    sys.path.insert(0, SCRIPTS_DIR)

from component_deployer.nginx_deployer import update_nginx_config  # noqa: E402


class ConfigStub:
    def __init__(self, base_dir=None, component_paths=None):
        self._base_dir = base_dir
        self._component_paths = component_paths or {}

    def get_base_dir(self):
        return self._base_dir

    def get_component_install_path(self, name):
        return self._component_paths.get(name)


class TestNginxConfigRewrite(unittest.TestCase):
    def setUp(self):
        self.tmpdir = tempfile.mkdtemp(prefix="nginx_rewrite_")

    def tearDown(self):
        shutil.rmtree(self.tmpdir, ignore_errors=True)

    def _write_file(self, path, content):
        d = os.path.dirname(path)
        if not os.path.exists(d):
            os.makedirs(d)
        try:
            import io
            with io.open(path, 'w', encoding='utf-8') as f:
                f.write(content)
        except Exception:
            with open(path, 'w') as f:
                f.write(content)

    def _read_file(self, path):
        try:
            import io
            with io.open(path, 'r', encoding='utf-8') as f:
                return f.read()
        except Exception:
            with open(path, 'r') as f:
                data = f.read()
                try:
                    return data.decode('utf-8')
                except Exception:
                    return data

    def _make_nginx_component(self):
        comp_root = os.path.join(self.tmpdir, 'nginx')
        # 假设存在 sbin/nginx 文件以触发权限设置逻辑（Windows不强检权限结果）
        sbin = os.path.join(comp_root, 'sbin')
        if not os.path.exists(sbin):
            os.makedirs(sbin)
        self._write_file(os.path.join(sbin, 'nginx'), '')
        return comp_root

    def test_rewrite_success(self):
        comp_root = self._make_nginx_component()
        conf_file = os.path.join(comp_root, 'conf', 'nginx.conf')
        self._write_file(conf_file, (
            'http {\n'
            '  server {\n'
            '    location /file/ {\n'
            '      root  /var/www/fileA;\n'
            '    }\n'
            '    location /file/ {\n'
            '      root  /var/www/fileB;\n'
            '    }\n'
            '    location /.well-known/pki-validation/ {\n'
            '      root  /old/base;\n'
            '    }\n'
            '    location /minitrade {\n'
            '      alias /old/simulateTrade;\n'
            '    }\n'
            '  }\n'
            '}\n'
        ))
        base_dir = os.path.join(self.tmpdir, 'server_mini')
        miniinfo = os.path.join(self.tmpdir, 'miniinfo')
        simulate_trade = os.path.join(self.tmpdir, 'simulateTrade')
        # 确保 miniinfo/bin 与 simulateTrade 目录存在
        os.makedirs(os.path.join(miniinfo, 'bin'), exist_ok=True)
        os.makedirs(simulate_trade, exist_ok=True)

        cfg = ConfigStub(
            base_dir=base_dir,
            component_paths={'miniinfo': miniinfo, 'simulateTrade': simulate_trade}
        )

        update_nginx_config(cfg, comp_root, deploy_mode='full')
        out = self._read_file(conf_file)
        self.assertIn('location /file/', out)
        self.assertIn('root  {0}'.format(os.path.join(miniinfo, 'bin')), out)
        # 至少两处 /file/ root 应被改写
        self.assertTrue(out.count('root  {0}'.format(os.path.join(miniinfo, 'bin'))) >= 2)
        # well-known 改写为 base_dir
        self.assertIn('root  {0}'.format(base_dir), out)
        # minitrade 改写为 simulateTrade 目录，带末尾斜杠
        sim_path = simulate_trade if simulate_trade.endswith('/') else simulate_trade + '/'
        self.assertIn('alias {0}'.format(sim_path), out)

    def test_fail_less_than_two_file_roots(self):
        comp_root = self._make_nginx_component()
        conf_file = os.path.join(comp_root, 'conf', 'nginx.conf')
        self._write_file(conf_file, (
            'server {\n'
            '  location /file/ {\n'
            '    root  /one/place;\n'
            '  }\n'
            '  location /.well-known/pki-validation/ {\n'
            '    root  /old/base;\n'
            '  }\n'
            '  location /minitrade {\n'
            '    alias /old/simulateTrade;\n'
            '  }\n'
            '}\n'
        ))
        base_dir = os.path.join(self.tmpdir, 'server_mini')
        miniinfo = os.path.join(self.tmpdir, 'miniinfo')
        simulate_trade = os.path.join(self.tmpdir, 'simulateTrade')
        os.makedirs(os.path.join(miniinfo, 'bin'), exist_ok=True)
        os.makedirs(simulate_trade, exist_ok=True)
        cfg = ConfigStub(
            base_dir=base_dir,
            component_paths={'miniinfo': miniinfo, 'simulateTrade': simulate_trade}
        )
        with self.assertRaises(SystemExit):
            update_nginx_config(cfg, comp_root, deploy_mode='full')

    def test_fail_missing_well_known_or_minitrade(self):
        comp_root = self._make_nginx_component()
        conf_file = os.path.join(comp_root, 'conf', 'nginx.conf')
        # 缺少 well-known 与 minitrade 块
        self._write_file(conf_file, (
            'server {\n'
            '  location /file/ {\n'
            '    root  /a;\n'
            '  }\n'
            '  location /file/ {\n'
            '    root  /b;\n'
            '  }\n'
            '}\n'
        ))
        base_dir = os.path.join(self.tmpdir, 'server_mini')
        miniinfo = os.path.join(self.tmpdir, 'miniinfo')
        simulate_trade = os.path.join(self.tmpdir, 'simulateTrade')
        os.makedirs(os.path.join(miniinfo, 'bin'), exist_ok=True)
        os.makedirs(simulate_trade, exist_ok=True)
        cfg = ConfigStub(
            base_dir=base_dir,
            component_paths={'miniinfo': miniinfo, 'simulateTrade': simulate_trade}
        )
        with self.assertRaises(SystemExit):
            update_nginx_config(cfg, comp_root, deploy_mode='full')


if __name__ == '__main__':
    unittest.main()
