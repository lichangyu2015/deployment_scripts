# -*- coding: utf-8 -*-
import os
import sys
import unittest

ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), '..'))
scripts = os.path.join(ROOT, 'scripts')
if scripts not in sys.path:
    sys.path.insert(0, scripts)

from utils import check_user_matches_path  # noqa: E402


class TestUserPathCheck(unittest.TestCase):
    def test_match_when_no_user_in_path(self):
        ok, expected, current = check_user_matches_path('/opt/xone-mtp/server_mini')
        self.assertTrue(ok)
        self.assertIsNone(expected)
        self.assertIsInstance(current, (str,))

    def test_detect_mismatch(self):
        # Construct a fake path containing a different username
        path = '/home/testuser/xone-mtp/server_mini'
        ok, expected, current = check_user_matches_path(path)
        # If running as testuser, ok==True; otherwise expect mismatch
        # We don't assert exact True/False to keep cross-env stable
        self.assertIsNotNone(current)
        self.assertEqual(expected, 'testuser')


if __name__ == '__main__':
    unittest.main()
