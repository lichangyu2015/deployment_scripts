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


class TestDeployRootAndFullConfirm(unittest.TestCase):
    def setUp(self):
        self.tmpdir = tempfile.mkdtemp(prefix="deploy_root_")
        self.assets = os.path.join(self.tmpdir, 'assets')
        self.base = os.path.join(self.tmpdir, 'base')
        os.makedirs(self.assets, exist_ok=True)
        os.makedirs(self.base, exist_ok=True)
        # 给 base 放一个文件以触发确认
        with open(os.path.join(self.base, 'stale.txt'), 'w') as f:
            f.write('stale')
        self.cfg = os.path.join(self.tmpdir, 'hosts.ini')
        with open(self.cfg, 'w') as cfg:
            cfg.write('[all:vars]\n')
            cfg.write('base_dir={0}\n'.format(self.base))
            cfg.write('source_file={0}\n'.format(self.assets))
            cfg.write('enable_message_distribution=false\n')

    def tearDown(self):
        shutil.rmtree(self.tmpdir, ignore_errors=True)

    def test_root_user_block(self):
        app = DeploymentApp(config_file=self.cfg, deploy_mode='full')
        # 模拟 root 用户：补丁到 deploy_app 模块内引用的符号
        with patch_attr(da, 'check_root_user', lambda: True):
            with self.assertRaises(SystemExit) as cm:
                app.run()
            self.assertEqual(cm.exception.code, 1)

    def test_full_confirm_refuse(self):
        app = DeploymentApp(config_file=self.cfg, deploy_mode='full')
        with self.assertRaises(SystemExit) as cm:
            with patch_attr(da, 'input', lambda prompt='': 'no'):
                app.run()
        # 用户取消部署返回码为0或1均可视为拒绝
        self.assertIn(cm.exception.code, (0, 1))


if __name__ == '__main__':
    unittest.main()
