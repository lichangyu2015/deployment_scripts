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


class TestDeployModeSelection(unittest.TestCase):
    def test_full_mode_forced(self):
        app = DeploymentApp(deploy_mode=None)
        mode = app._select_deployment_mode()
        self.assertEqual(mode, 'full')


if __name__ == '__main__':
    unittest.main()
