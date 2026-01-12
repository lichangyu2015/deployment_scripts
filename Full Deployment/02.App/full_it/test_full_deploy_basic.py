#!/usr/bin/env python
# -*- coding: utf-8 -*-
import os
import sys
import tempfile
import shutil
import unittest

BASE_DIR = os.path.dirname(os.path.abspath(__file__))
APP_DIR = os.path.abspath(os.path.join(BASE_DIR, '..'))
SCRIPTS_DIR = os.path.join(APP_DIR, 'scripts')
if SCRIPTS_DIR not in sys.path:
    sys.path.insert(0, SCRIPTS_DIR)

import deploy_app as da  # noqa: E402
from deploy_app import DeploymentApp  # noqa: E402


class patch_attr(object):
    def __init__(self, obj, name, value):
        self.obj = obj
        self.name = name
        self.value = value
        self._had = False
        self._old = None

    def __enter__(self):
        self._had = hasattr(self.obj, self.name)
        if self._had:
            self._old = getattr(self.obj, self.name)
        setattr(self.obj, self.name, self.value)
        return self

    def __exit__(self, exc_type, exc, tb):
        if self._had:
            setattr(self.obj, self.name, self._old)
        else:
            try:
                delattr(self.obj, self.name)
            except Exception:
                pass


class TestFullDeployBasic(unittest.TestCase):
    def setUp(self):
        self.tmpdir = tempfile.mkdtemp()
        self.assets = os.path.join(self.tmpdir, 'assets')
        self.base = os.path.join(self.tmpdir, 'base')
        for d in (self.assets, self.base):
            if not os.path.exists(d):
                os.makedirs(d)

        # 组件资产：message_distribution 简单文件；control_script 带一层嵌套目录以验证扁平化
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

        # 在 base 预置文件以触发全量确认提示
        with open(os.path.join(self.base, 'stale.txt'), 'w') as f:
            f.write('stale')

        # 配置文件
        self.cfg = os.path.join(self.tmpdir, 'hosts.ini')
        with open(self.cfg, 'w') as cfg:
            cfg.write('[all:vars]\n')
            cfg.write('base_dir={0}\n'.format(self.base))
            cfg.write('source_file={0}\n'.format(self.assets))
            # 仅启用无额外配置依赖的组件，避免要求特定 conf 存在
            cfg.write('enable_message_manage_server=false\n')
            cfg.write('enable_miniinfo=false\n')
            cfg.write('enable_minimanage=false\n')
            cfg.write('enable_message_distribution=true\n')
            cfg.write('enable_control_script=true\n')
            cfg.write('enable_collection=false\n')
            cfg.write('enable_nginx=false\n')
            cfg.write('enable_simulateTrade=false\n')
            # 安装路径（相对 base_dir）
            cfg.write('message_distribution_install_path=message_distribution\n')
            cfg.write('control_script_install_path=control_script\n')

    def tearDown(self):
        shutil.rmtree(self.tmpdir, ignore_errors=True)

    def test_full_deploy_wipes_and_copies(self):
        app = DeploymentApp(config_file=self.cfg, deploy_mode='full')
        # 自动确认
        with patch_attr(da, 'input', lambda prompt='': 'yes'):
            app.run()

        # base 目录应被清空后重建；组件文件应被复制
        self.assertFalse(os.path.exists(os.path.join(self.base, 'stale.txt')))
        self.assertTrue(os.path.exists(os.path.join(self.base, 'message_distribution', 'new.txt')))

        # control_script 应完成扁平化：存在 inner.txt，且不应保留嵌套目录
        self.assertTrue(os.path.exists(os.path.join(self.base, 'control_script', 'inner.txt')))
        self.assertFalse(os.path.exists(os.path.join(self.base, 'control_script', 'control_script')))


if __name__ == '__main__':
    unittest.main()
