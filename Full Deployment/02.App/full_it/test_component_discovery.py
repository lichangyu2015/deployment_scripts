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

class TestComponentDiscovery(unittest.TestCase):
    def test_find_components(self):
        app = DeploymentApp(config_file='hosts.ini', deploy_mode='full')
        component_paths = app._find_components()
        enabled = app.config.get_enabled_components()
        for comp in enabled:
            self.assertIn(comp, component_paths)

if __name__ == '__main__':
    unittest.main()
