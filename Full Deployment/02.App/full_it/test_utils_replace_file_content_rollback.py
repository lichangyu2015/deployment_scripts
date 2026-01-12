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

from utils import replace_file_content  # noqa: E402


class TestUtilsReplaceFileContentRollback(unittest.TestCase):
    def setUp(self):
        self.tmpdir = tempfile.mkdtemp(prefix="utils_rollback_")

    def tearDown(self):
        shutil.rmtree(self.tmpdir, ignore_errors=True)

    def test_invalid_replacement_rolls_back(self):
        p = os.path.join(self.tmpdir, 'cfg.txt')
        with open(p, 'w', encoding='utf-8') as f:
            f.write('key=value')
        # 提供不合法的 replacement（引用不存在的分组），触发 re.error
        with self.assertRaises(Exception):
            replace_file_content(p, r'(key)=(value)', r'\g<1>=\g<9>', backup=True)
        # 文件内容应被回滚为原值
        with open(p, 'r', encoding='utf-8') as f:
            self.assertEqual(f.read(), 'key=value')


if __name__ == '__main__':
    unittest.main()
