#!/usr/bin/env python
# -*- coding: utf-8 -*-
import os
import shutil
import tempfile
import unittest
import sys
import zipfile

BASE_DIR = os.path.dirname(os.path.abspath(__file__))
APP_DIR = os.path.abspath(os.path.join(BASE_DIR, '..'))
SCRIPTS_DIR = os.path.join(APP_DIR, 'scripts')
if SCRIPTS_DIR not in sys.path:
    sys.path.insert(0, SCRIPTS_DIR)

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


class TestDeployFindComponentsPriority(unittest.TestCase):
    def setUp(self):
        self.tmpdir = tempfile.mkdtemp(prefix="find_comp_")
        self.assets = os.path.join(self.tmpdir, 'assets')
        self.base = os.path.join(self.tmpdir, 'base')
        os.makedirs(self.assets, exist_ok=True)
        os.makedirs(self.base, exist_ok=True)
        self.cfg = os.path.join(self.tmpdir, 'hosts.ini')
        with open(self.cfg, 'w') as cfg:
            cfg.write('[all:vars]\n')
            cfg.write('base_dir={0}\n'.format(self.base))
            cfg.write('source_file={0}\n'.format(self.assets))
            cfg.write('enable_miniinfo=true\n')
            cfg.write('miniinfo_install_path=miniinfo\n')

    def tearDown(self):
        shutil.rmtree(self.tmpdir, ignore_errors=True)

    def test_directory_preferred_over_zip(self):
        # 既有目录又有 zip，期望优先使用目录
        mini_dir = os.path.join(self.assets, 'miniinfo-v1.0.9.0')
        os.makedirs(mini_dir, exist_ok=True)
        zp = os.path.join(self.assets, 'miniinfo-1.2.3.zip')
        with zipfile.ZipFile(zp, 'w') as z:
            z.writestr('miniinfo/bin/x', 'x')
        app = DeploymentApp(config_file=self.cfg, deploy_mode='full')
        # 自动确认
        import deploy_app as da
        with patch_attr(da, 'input', lambda prompt='': 'yes'):
            paths = app._find_components()
        self.assertEqual(paths['miniinfo'], mini_dir)

    def test_zip_only_extracts(self):
        zp = os.path.join(self.assets, 'miniinfo-1.2.3.zip')
        with zipfile.ZipFile(zp, 'w') as z:
            z.writestr('miniinfo/bin/x', 'x')
        app = DeploymentApp(config_file=self.cfg, deploy_mode='full')
        import deploy_app as da
        with patch_attr(da, 'input', lambda prompt='': 'yes'):
            paths = app._find_components()
        self.assertTrue(paths['miniinfo'].startswith(self.assets))
        self.assertTrue(os.path.isdir(paths['miniinfo']))


if __name__ == '__main__':
    unittest.main()
