# -*- coding: utf-8 -*-
import os
import sys
import shutil
import tempfile
import unittest

# Add incremental_scripts to path
ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), '..'))
INC_SCRIPTS = os.path.join(ROOT, 'incremental_scripts')
if INC_SCRIPTS not in sys.path:
    sys.path.insert(0, INC_SCRIPTS)

from component_deployer import nginx_deployer  # noqa: E402


class TestNginxDeployerUnit(unittest.TestCase):
    def setUp(self):
        self.tmp = tempfile.mkdtemp()
        # install path structure
        self.install_path = os.path.join(self.tmp, 'install_nginx')
        os.makedirs(os.path.join(self.install_path, 'conf'))
        os.makedirs(os.path.join(self.install_path, 'sbin'))
        # create dummy nginx binary
        with open(os.path.join(self.install_path, 'sbin', 'nginx'), 'w') as f:
            f.write('#!/bin/sh\n')
        # initial conf (should be overwritten by restore)
        self.install_conf_file = os.path.join(self.install_path, 'conf', 'nginx.conf')
        with open(self.install_conf_file, 'w') as f:
            f.write('new_config_should_be_overwritten')
        # backup path structure
        self.backup_base = os.path.join(self.tmp, 'back_up')
        backup_conf_dir = os.path.join(self.backup_base, 'nginx', 'conf')
        os.makedirs(backup_conf_dir)
        with open(os.path.join(backup_conf_dir, 'nginx.conf'), 'w') as f:
            f.write('orig_config_restored')
        with open(os.path.join(backup_conf_dir, 'server.key'), 'w') as f:
            f.write('KEYDATA')
        with open(os.path.join(backup_conf_dir, 'server.crt'), 'w') as f:
            f.write('CRT')

    def tearDown(self):
        shutil.rmtree(self.tmp, ignore_errors=True)

    def test_restore_conf_and_certs(self):
        nginx_deployer.update_nginx_config(config=None, component_install_path=self.install_path, backup_base_path=self.backup_base)
        # nginx.conf should be restored from backup
        with open(self.install_conf_file, 'r') as f:
            content = f.read()
        self.assertEqual(content, 'orig_config_restored')
        # cert files exist
        self.assertTrue(os.path.exists(os.path.join(self.install_path, 'conf', 'server.key')))
        self.assertTrue(os.path.exists(os.path.join(self.install_path, 'conf', 'server.crt')))

    def test_no_backup_skip_restore(self):
        # call with no backup path should not raise and keep conf
        nginx_deployer.update_nginx_config(config=None, component_install_path=self.install_path, backup_base_path=None)
        with open(self.install_conf_file, 'r') as f:
            content = f.read()
        self.assertEqual(content, 'new_config_should_be_overwritten')


if __name__ == '__main__':
    unittest.main()
