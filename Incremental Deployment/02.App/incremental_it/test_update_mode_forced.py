import unittest
import os
import sys

# Make update_scripts importable and ensure scripts is available to it
BASE_DIR = os.path.dirname(os.path.abspath(__file__))
APP_DIR = os.path.abspath(os.path.join(BASE_DIR, '..'))
UPDATE_SCRIPTS = os.path.join(APP_DIR, 'incremental_scripts')
if UPDATE_SCRIPTS not in sys.path:
    sys.path.insert(0, UPDATE_SCRIPTS)

from incremental_deploy_app import UpdateDeploymentApp


class TestUpdateModeForced(unittest.TestCase):
    def test_increment_mode_forced(self):
        app = UpdateDeploymentApp(config_file='incremental_hosts.ini')
        self.assertEqual(app.deploy_mode, 'increment')


if __name__ == '__main__':
    unittest.main()
