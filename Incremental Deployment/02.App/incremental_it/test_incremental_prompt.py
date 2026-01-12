#!/usr/bin/env python
# -*- coding: utf-8 -*-
import os
import sys
import tempfile
import shutil
import unittest

BASE_DIR = os.path.dirname(os.path.abspath(__file__))
APP_DIR = os.path.abspath(os.path.join(BASE_DIR, '..'))
UPDATE_SCRIPTS = os.path.join(APP_DIR, 'incremental_scripts')
if UPDATE_SCRIPTS not in sys.path:
    sys.path.insert(0, UPDATE_SCRIPTS)

import incremental_deploy_app as ida  # noqa: E402
from incremental_deploy_app import UpdateDeploymentApp  # noqa: E402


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


class TestIncrementalPrompt(unittest.TestCase):
    def setUp(self):
        self.tmpdir = tempfile.mkdtemp()
        self.assets = os.path.join(self.tmpdir, 'assets')
        self.base = os.path.join(self.tmpdir, 'base')
        d = os.path.join(self.assets, 'collection')
        if not os.path.exists(d):
            os.makedirs(d)
        with open(os.path.join(self.assets, 'collection', 'new.txt'), 'w') as f:
            f.write('new')
        # original为空目录
        self.original = os.path.join(self.base, 'collection')
        if not os.path.exists(self.original):
            os.makedirs(self.original)
        # 配置
        self.cfg_path = os.path.join(self.tmpdir, 'incremental_hosts.ini')
        with open(self.cfg_path, 'w') as cfg:
            cfg.write('[all:vars]\n')
            cfg.write('base_dir={0}\n'.format(self.base))
            cfg.write('source_file={0}\n'.format(self.assets))
            cfg.write('enable_collection=true\n')
            cfg.write('collection_install_path=collection\n')
            cfg.write('collection_original_path=collection\n')

    def tearDown(self):
        shutil.rmtree(self.tmpdir, ignore_errors=True)

    def test_prompt_no_exits(self):
        app = UpdateDeploymentApp(config_file=self.cfg_path)
        with patch_attr(ida, 'input', lambda prompt='': 'no'):
            with self.assertRaises(SystemExit) as cm:
                app.run()
            self.assertEqual(cm.exception.code, 0)

    def test_prompt_yes_continues(self):
        app = UpdateDeploymentApp(config_file=self.cfg_path)
        with patch_attr(ida, 'input', lambda prompt='': 'yes'):
            app.run()
        # 完成后应已创建安装文件
        self.assertTrue(os.path.exists(os.path.join(self.base, 'collection', 'new.txt')))


if __name__ == '__main__':
    unittest.main()
