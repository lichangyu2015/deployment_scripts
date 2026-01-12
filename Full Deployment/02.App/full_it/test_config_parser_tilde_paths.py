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

from config_parser import ConfigParser  # noqa: E402


class TestConfigParserTildePaths(unittest.TestCase):
    def setUp(self):
        self.tmpdir = tempfile.mkdtemp(prefix="cfg_tilde_")
        self.hosts = os.path.join(self.tmpdir, 'hosts.ini')

    def tearDown(self):
        shutil.rmtree(self.tmpdir, ignore_errors=True)

    def test_tilde_expansion(self):
        home = os.path.expanduser('~')
        assets_dir = os.path.join(self.tmpdir, 'assets')
        os.makedirs(assets_dir, exist_ok=True)
        with open(self.hosts, 'w') as f:
            f.write('[all:vars]\n')
            f.write('base_dir=~\n')
            f.write('source_file={0}\n'.format(assets_dir))
        cp = ConfigParser(self.hosts)
        self.assertEqual(cp.get_base_dir(), home)


if __name__ == '__main__':
    unittest.main()
