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

from component_deployer.control_script_deployer import update_control_script_config  # noqa: E402


class ConfigStub:
    def __init__(self, mapping=None):
        self.mapping = mapping or {}

    def get(self, key, default=None):
        return self.mapping.get(key, default)


class TestControlScriptEmptyFlatten(unittest.TestCase):
    def setUp(self):
        self.tmpdir = tempfile.mkdtemp(prefix="ctrl_empty_")

    def tearDown(self):
        shutil.rmtree(self.tmpdir, ignore_errors=True)

    def test_flatten_empty_nested(self):
        comp_root = os.path.join(self.tmpdir, 'control_script')
        nested = os.path.join(comp_root, 'control_script')
        os.makedirs(nested, exist_ok=True)  # 嵌套目录为空
        update_control_script_config(ConfigStub({}), comp_root)
        self.assertFalse(os.path.exists(nested))
        # 顶层仍为空目录
        self.assertTrue(os.path.isdir(comp_root))
        self.assertEqual(len(os.listdir(comp_root)), 0)


if __name__ == '__main__':
    unittest.main()
