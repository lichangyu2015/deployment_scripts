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

import utils as ut  # noqa: E402


class TestUtilsErrorsAndEncoding(unittest.TestCase):
    def setUp(self):
        self.tmpdir = tempfile.mkdtemp(prefix="utils_err_")

    def tearDown(self):
        shutil.rmtree(self.tmpdir, ignore_errors=True)

    def test_run_command_error_check_false(self):
        rc, out, err = ut.run_command('not_a_real_command', check=False)
        self.assertNotEqual(rc, 0)
        # 兼容 Python3 在 Windows 返回 bytes 的情况
        if isinstance(err, bytes):
            err = err.decode('utf-8', errors='ignore')
        self.assertIsInstance(err, str)

    def test_run_command_error_check_true(self):
        with self.assertRaises(RuntimeError):
            ut.run_command('not_a_real_command', check=True)

    def test_extract_zip_to_dir_invalid_args(self):
        # zip 不存在
        target = os.path.join(self.tmpdir, 'assets')
        os.makedirs(target, exist_ok=True)
        with self.assertRaises(RuntimeError):
            ut.extract_zip_to_dir(os.path.join(self.tmpdir, 'missing.zip'), target)
        # 目标不是目录
        fake_zip = os.path.join(self.tmpdir, 'f.zip')
        import zipfile
        with zipfile.ZipFile(fake_zip, 'w') as z:
            z.writestr('x/y', 'z')
        not_dir = os.path.join(self.tmpdir, 'not_dir.txt')
        with open(not_dir, 'w') as f:
            f.write('x')
        with self.assertRaises(RuntimeError):
            ut.extract_zip_to_dir(fake_zip, not_dir)

    def test_extract_tar_to_dir_invalid_args(self):
        # tar 不存在
        target = os.path.join(self.tmpdir, 'assets2')
        os.makedirs(target, exist_ok=True)
        with self.assertRaises(RuntimeError):
            ut.extract_tar_to_dir(os.path.join(self.tmpdir, 'missing.tar'), target)
        # 目标不是目录
        tar_path = os.path.join(self.tmpdir, 'a.tar')
        import tarfile
        ftemp = os.path.join(self.tmpdir, 'a.txt')
        with open(ftemp, 'w') as f:
            f.write('x')
        with tarfile.open(tar_path, 'w') as tf:
            tf.add(ftemp, arcname='a.txt')
        not_dir = os.path.join(self.tmpdir, 'not_dir2.txt')
        with open(not_dir, 'w') as f:
            f.write('x')
        with self.assertRaises(RuntimeError):
            ut.extract_tar_to_dir(tar_path, not_dir)

    def test_compat_open_with_encoding(self):
        fpath = os.path.join(self.tmpdir, 'enc.txt')
        # 使用 compat_open 的 encoding 分支
        with ut.compat_open(fpath, 'w', encoding='utf-8') as f:
            f.write('中文测试')
        with ut.compat_open(fpath, 'r', encoding='utf-8') as f:
            content = f.read()
        self.assertIn('中文', content)


if __name__ == '__main__':
    unittest.main()
