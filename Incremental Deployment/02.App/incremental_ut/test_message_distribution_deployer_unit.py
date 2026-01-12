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

from component_deployer import message_distribution_deployer  # noqa: E402


class TestMessageDistributionDeployerUnit(unittest.TestCase):
    def setUp(self):
        self.tmp = tempfile.mkdtemp()
        # install path structure for message_distribution
        self.install_path = os.path.join(self.tmp, 'install_message_distribution', 'server_message_distribution')
        os.makedirs(os.path.join(self.install_path, 'conf'))
        os.makedirs(os.path.join(self.install_path, 'log'))
        os.makedirs(os.path.join(self.install_path, 'bin'))
        os.makedirs(os.path.join(self.install_path, 'bin', '_log'))
        # create dummy files in install that should be overwritten by restore
        with open(os.path.join(self.install_path, 'conf', 'new.conf'), 'w') as f:
            f.write('new_conf')
        with open(os.path.join(self.install_path, 'log', 'new.log'), 'w') as f:
            f.write('new_log')
        with open(os.path.join(self.install_path, 'bin', '_log', 'new.txt'), 'w') as f:
            f.write('new_bin_log')

        # backup base path structure
        self.backup_base = os.path.join(self.tmp, 'back_up')
        backup_root = os.path.join(self.backup_base, 'message_distribution', 'server_message_distribution')
        os.makedirs(os.path.join(backup_root, 'conf'))
        os.makedirs(os.path.join(backup_root, 'log'))
        os.makedirs(os.path.join(backup_root, 'bin', '_log'))
        # write original files in backup
        with open(os.path.join(backup_root, 'conf', 'orig.conf'), 'w') as f:
            f.write('orig_conf')
        with open(os.path.join(backup_root, 'log', 'orig.log'), 'w') as f:
            f.write('orig_log')
        with open(os.path.join(backup_root, 'bin', '_log', 'orig.txt'), 'w') as f:
            f.write('orig_bin_log')

    def tearDown(self):
        shutil.rmtree(self.tmp, ignore_errors=True)

    def test_restore_conf_log_bin_log(self):
        component_install_parent = os.path.dirname(self.install_path)
        message_distribution_deployer.update_message_distribution_config(
            config=None,
            component_install_path=component_install_parent,
            backup_base_path=self.backup_base
        )
        # conf restored
        self.assertTrue(os.path.exists(os.path.join(self.install_path, 'conf', 'orig.conf')))
        self.assertFalse(os.path.exists(os.path.join(self.install_path, 'conf', 'new.conf')))  # overwritten by restore
        # log restored
        self.assertTrue(os.path.exists(os.path.join(self.install_path, 'log', 'orig.log')))
        self.assertFalse(os.path.exists(os.path.join(self.install_path, 'log', 'new.log')))  # overwritten by restore
        # bin/_log restored
        self.assertTrue(os.path.exists(os.path.join(self.install_path, 'bin', '_log', 'orig.txt')))
        self.assertFalse(os.path.exists(os.path.join(self.install_path, 'bin', '_log', 'new.txt')))  # overwritten

    def test_no_backup_skip(self):
        component_install_parent = os.path.dirname(self.install_path)
        # call with no backup path should not raise and keep new files
        message_distribution_deployer.update_message_distribution_config(
            config=None,
            component_install_path=component_install_parent,
            backup_base_path=None
        )
        self.assertTrue(os.path.exists(os.path.join(self.install_path, 'conf', 'new.conf')))
        self.assertTrue(os.path.exists(os.path.join(self.install_path, 'log', 'new.log')))
        self.assertTrue(os.path.exists(os.path.join(self.install_path, 'bin', '_log', 'new.txt')))


if __name__ == '__main__':
    unittest.main()
