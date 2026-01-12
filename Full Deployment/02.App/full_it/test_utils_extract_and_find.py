#!/usr/bin/env python
# -*- coding: utf-8 -*-
import os
import shutil
import tempfile
import unittest
import sys
import zipfile
import tarfile

BASE_DIR = os.path.dirname(os.path.abspath(__file__))
APP_DIR = os.path.abspath(os.path.join(BASE_DIR, '..'))
SCRIPTS_DIR = os.path.join(APP_DIR, 'scripts')
if SCRIPTS_DIR not in sys.path:
    sys.path.insert(0, SCRIPTS_DIR)

from utils import extract_zip_to_dir, extract_tar_to_dir, find_component_dir, find_component_zip  # noqa: E402


class TestUtilsExtractAndFind(unittest.TestCase):
    def setUp(self):
        self.tmpdir = tempfile.mkdtemp(prefix="utils_extr_")
        self.assets = os.path.join(self.tmpdir, 'assets')
        os.makedirs(self.assets, exist_ok=True)

    def tearDown(self):
        shutil.rmtree(self.tmpdir, ignore_errors=True)

    def _make_zip(self, zip_path, structure):
        with zipfile.ZipFile(zip_path, 'w') as z:
            for name, content in structure.items():
                z.writestr(name, content)

    def _make_tar(self, tar_path, files):
        with tarfile.open(tar_path, 'w') as t:
            for rel, content in files.items():
                abspath = os.path.join(self.tmpdir, rel)
                os.makedirs(os.path.dirname(abspath), exist_ok=True)
                with open(abspath, 'w', encoding='utf-8') as f:
                    f.write(content)
                t.add(abspath, arcname=rel)

    def test_extract_zip_single_top_dir(self):
        zip_path = os.path.join(self.assets, 'miniinfo.zip')
        self._make_zip(zip_path, {
            'miniinfo/README.txt': 'hello',
            'miniinfo/bin/miniinfo': 'bin',
        })
        out_dir = extract_zip_to_dir(zip_path, self.assets)
        self.assertTrue(out_dir.endswith('miniinfo'))
        self.assertTrue(os.path.isdir(out_dir))

    def test_extract_zip_multi_top_levels(self):
        zip_path = os.path.join(self.assets, 'minimanage.zip')
        self._make_zip(zip_path, {
            'bin/minimanage': 'bin',
            'conf/mini_server.toml': 'conf',
        })
        out_dir = extract_zip_to_dir(zip_path, self.assets)
        self.assertTrue(out_dir.endswith('minimanage'))
        self.assertTrue(os.path.isdir(out_dir))

    def test_extract_tar_creates_app_dir(self):
        tar_path = os.path.join(self.assets, 'app.tar')
        self._make_tar(tar_path, {
            'app/miniinfo.zip': 'zipbin',
        })
        extract_tar_to_dir(tar_path, self.assets)
        self.assertTrue(os.path.isdir(os.path.join(self.assets, 'app')))

    def test_find_component_dir_and_zip(self):
        # 目录匹配（精确与模糊）
        os.makedirs(os.path.join(self.assets, 'minimanage-v1.0.9.0'), exist_ok=True)
        os.makedirs(os.path.join(self.assets, 'collection_xxx'), exist_ok=True)
        d1 = find_component_dir(self.assets, 'minimanage', max_depth=2)
        self.assertTrue(d1.endswith('minimanage-v1.0.9.0'))
        d2 = find_component_dir(self.assets, 'collection', max_depth=2)
        self.assertTrue('collection' in os.path.basename(d2))
        # zip 匹配
        zp = os.path.join(self.assets, 'miniinfo-1.2.3.zip')
        with zipfile.ZipFile(zp, 'w') as z:
            z.writestr('miniinfo/file', 'x')
        fz = find_component_zip(self.assets, 'miniinfo', max_depth=2)
        self.assertEqual(fz, zp)


if __name__ == '__main__':
    unittest.main()
