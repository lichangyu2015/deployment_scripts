#!/usr/bin/env python
# -*- coding: utf-8 -*-
import os
import sys
import tempfile
import shutil
import unittest
import tarfile
import zipfile

BASE_DIR = os.path.dirname(os.path.abspath(__file__))
APP_DIR = os.path.abspath(os.path.join(BASE_DIR, '..'))
SCRIPTS_DIR = os.path.join(APP_DIR, 'scripts')
if SCRIPTS_DIR not in sys.path:
    sys.path.insert(0, SCRIPTS_DIR)

from deploy_app import DeploymentApp  # noqa: E402


class TestComponentDiscoveryAppTar(unittest.TestCase):
    def setUp(self):
        self.tmpdir = tempfile.mkdtemp(prefix="find_app_")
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

    def _make_tar_with_zip(self, zip_name_inside_app, zip_content_root='miniinfo'):
        # 先创建一个 zip 文件
        zip_temp = os.path.join(self.tmpdir, 'inner.zip')
        with zipfile.ZipFile(zip_temp, 'w') as z:
            z.writestr('{0}/bin/x'.format(zip_content_root), 'x')
        # 再打包成 app.tar，包含 app/<zip_name_inside_app>
        tar_path = os.path.join(self.assets, 'app.tar')
        with tarfile.open(tar_path, 'w') as tar:
            tar.add(zip_temp, arcname=os.path.join('app', zip_name_inside_app))
        os.remove(zip_temp)
        return tar_path

    def test_find_from_app_tar_inner_zip(self):
        # 在 assets 根放置 app.tar，内部包含 app/miniinfo-1.2.3.zip
        self._make_tar_with_zip('miniinfo-1.2.3.zip', zip_content_root='miniinfo')
        app = DeploymentApp(config_file=self.cfg, deploy_mode='full')
        paths = app._find_components()
        # 解压后应识别到 miniinfo 目录
        self.assertIn('miniinfo', paths)
        self.assertTrue(os.path.isdir(paths['miniinfo']))

    def test_app_dir_no_matching_zip_raises(self):
        # app.tar 内只有非匹配 zip，miniinfo 启用但无法在 app 内找到对应 zip
        self._make_tar_with_zip('other-1.0.zip', zip_content_root='other')
        app = DeploymentApp(config_file=self.cfg, deploy_mode='full')
        with self.assertRaises(RuntimeError) as cm:
            app._find_components()
        self.assertIn('app 目录中无对应压缩包', str(cm.exception))


if __name__ == '__main__':
    unittest.main()
