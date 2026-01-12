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
from deploy_app import main as cli_main  # noqa: E402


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


class TestCliMainModes(unittest.TestCase):
    def setUp(self):
        self.tmpdir = tempfile.mkdtemp(prefix="cli_main_")
        self.assets = os.path.join(self.tmpdir, 'assets')
        self.base = os.path.join(self.tmpdir, 'base')
        os.makedirs(self.assets, exist_ok=True)
        os.makedirs(self.base, exist_ok=True)
        # 控制脚本资产（最少依赖）
        cs = os.path.join(self.assets, 'control_script')
        cs_nested = os.path.join(cs, 'control_script')
        os.makedirs(cs_nested, exist_ok=True)
        with open(os.path.join(cs_nested, 'inner.txt'), 'w') as f:
            f.write('x')
        # 配置文件
        self.cfg = os.path.join(self.tmpdir, 'hosts.ini')
        with open(self.cfg, 'w') as cfg:
            cfg.write('[all:vars]\n')
            cfg.write('base_dir={0}\n'.format(self.base))
            cfg.write('source_file={0}\n'.format(self.assets))
            cfg.write('enable_control_script=true\n')
            cfg.write('control_script_install_path=control_script\n')

    def tearDown(self):
        shutil.rmtree(self.tmpdir, ignore_errors=True)

    def test_cli_main_full(self):
        argv = ['prog', '-c', self.cfg, '-m', 'full']
        with patch_attr(sys, 'argv', argv), patch_attr(da, 'input', lambda prompt='': 'yes'), patch_attr(da, 'check_root_user', lambda: False):
            cli_main()
        # 验证安装结果
        self.assertTrue(os.path.exists(os.path.join(self.base, 'control_script', 'inner.txt')))

    def test_cli_main_increment(self):
        # 为避免增量备份提示，配置原始路径为非空目录
        orig = os.path.join(self.base, 'orig_ctrl')
        os.makedirs(orig, exist_ok=True)
        with open(os.path.join(orig, 'old.txt'), 'w') as f:
            f.write('old')
        # 更新配置：original_path
        with open(self.cfg, 'a') as cfg:
            cfg.write('control_script_original_path={0}\n'.format(orig))
        argv = ['prog', '-c', self.cfg, '-m', 'increment']
        with patch_attr(sys, 'argv', argv), patch_attr(da, 'input', lambda prompt='': 'yes'), patch_attr(da, 'check_root_user', lambda: False):
            cli_main()
        # 验证安装结果与备份存在
        self.assertTrue(os.path.exists(os.path.join(self.base, 'control_script', 'inner.txt')))
        # back_up 目录存在
        proj_root = os.path.dirname(SCRIPTS_DIR)
        back_root = os.path.join(proj_root, 'back_up')
        self.assertTrue(os.path.isdir(back_root))


if __name__ == '__main__':
    unittest.main()
