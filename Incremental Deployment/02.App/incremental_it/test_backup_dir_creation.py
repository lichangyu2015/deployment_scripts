import unittest
import os
import sys

BASE_DIR = os.path.dirname(os.path.abspath(__file__))
APP_DIR = os.path.abspath(os.path.join(BASE_DIR, '..'))
UPDATE_SCRIPTS = os.path.join(APP_DIR, 'incremental_scripts')
if UPDATE_SCRIPTS not in sys.path:
    sys.path.insert(0, UPDATE_SCRIPTS)

from incremental_deploy_app import UpdateDeploymentApp


class TestBackupDirCreation(unittest.TestCase):
    def test_backup_dir_created(self):
        app = UpdateDeploymentApp(config_file='incremental_hosts.ini')
        app._prepare_backup()
        self.assertTrue(os.path.exists(app.backup_base_path))
        self.assertIn('back_up_', os.path.basename(app.backup_base_path))

if __name__ == '__main__':
    unittest.main()
