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


class TestIncrementBackupSuccess(unittest.TestCase):
    def setUp(self):
        self.tmpdir = tempfile.mkdtemp(prefix="inc_succ_")
        self.assets = os.path.join(self.tmpdir, 'assets')
        self.base = os.path.join(self.tmpdir, 'base')
        os.makedirs(self.assets, exist_ok=True)
        os.makedirs(self.base, exist_ok=True)
        # 组件资产与原始路径
        md_assets = os.path.join(self.assets, 'message_distribution')
        os.makedirs(md_assets, exist_ok=True)
        with open(os.path.join(md_assets, 'new.txt'), 'w') as f:
            f.write('new-md')
        self.md_orig = os.path.join(self.base, 'orig_md')
        os.makedirs(self.md_orig, exist_ok=True)
        with open(os.path.join(self.md_orig, 'old.txt'), 'w') as f:
            f.write('old-md')
        # 配置文件
        self.cfg = os.path.join(self.tmpdir, 'hosts.ini')
        with open(self.cfg, 'w') as cfg:
            cfg.write('[all:vars]\n')
            cfg.write('base_dir={0}\n'.format(self.base))
            cfg.write('source_file={0}\n'.format(self.assets))
            cfg.write('enable_message_distribution=true\n')
            cfg.write('message_distribution_install_path=message_distribution\n')
            cfg.write('message_distribution_original_path={0}\n'.format(self.md_orig))

    def tearDown(self):
        shutil.rmtree(self.tmpdir, ignore_errors=True)
        # 清理可能的 back_up 目录（位于项目根附近）
        proj_root = os.path.dirname(SCRIPTS_DIR)
        back_root = os.path.join(proj_root, 'back_up')
        if os.path.isdir(back_root):
            # 仅删除空目录以免影响其他测试
            for name in os.listdir(back_root):
                bp = os.path.join(back_root, name)
                shutil.rmtree(bp, ignore_errors=True)

    def test_increment_backup_and_copy(self):
        app = DeploymentApp(config_file=self.cfg, deploy_mode='increment')
        # 自动确认交互
        with patch_attr(da, 'input', lambda prompt='': 'yes'):
            app.run()
        # 备份目录存在且包含 old.txt
        self.assertIsNotNone(app.backup_base_path)
        backup_dir = os.path.join(app.backup_base_path, 'message_distribution')
        self.assertTrue(os.path.isdir(backup_dir))
        self.assertTrue(os.path.exists(os.path.join(backup_dir, 'old.txt')))
        # 安装目录包含新文件
        install_dir = os.path.join(self.base, 'message_distribution')
        self.assertTrue(os.path.exists(os.path.join(install_dir, 'new.txt')))


if __name__ == '__main__':
    unittest.main()
