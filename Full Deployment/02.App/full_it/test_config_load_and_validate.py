#!/usr/bin/env python
# -*- coding: utf-8 -*-
import unittest
import os
import sys

BASE_DIR = os.path.dirname(os.path.abspath(__file__))
APP_DIR = os.path.abspath(os.path.join(BASE_DIR, '..'))
SCRIPTS_DIR = os.path.join(APP_DIR, 'scripts')
if SCRIPTS_DIR not in sys.path:
    sys.path.insert(0, SCRIPTS_DIR)

import deploy_app as da  # noqa: E402
from deploy_app import DeploymentApp  # noqa: E402

class TestConfigLoadAndValidate(unittest.TestCase):
    def test_config_load_success(self):
        app = DeploymentApp(config_file='hosts.ini', deploy_mode='full')
        self.assertIsNotNone(app.config)
        self.assertTrue(app.config.get_base_dir())
        self.assertTrue(app.config.get_source_file())

    def test_config_load_fail(self):
        with self.assertRaises(SystemExit):
            DeploymentApp(config_file='not_exist.ini', deploy_mode='full')

if __name__ == '__main__':
    unittest.main()
