# -*- coding: utf-8 -*-
import os
import sys
import shutil
import tempfile
import unittest

ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), '..'))
INC_SCRIPTS = os.path.join(ROOT, 'incremental_scripts')
if INC_SCRIPTS not in sys.path:
    sys.path.insert(0, INC_SCRIPTS)

from incremental_deploy_app import UpdateDeploymentApp  # noqa: E402
from utils import ensure_dir  # noqa: E402


class TestNginxIncrementalRestore(unittest.TestCase):
    def setUp(self):
        self.tmp = tempfile.mkdtemp()
        # Prepare base, original, assets
        self.base_dir = os.path.join(self.tmp, 'base')
        self.assets_dir = os.path.join(self.tmp, 'assets')
        self.backup_dir = os.path.join(self.tmp, 'back_up')
        for p in (self.base_dir, self.assets_dir, self.backup_dir):
            ensure_dir(p)
        # original path with conf and certs
        self.original_nginx = os.path.join(self.base_dir, 'nginx')
        ensure_dir(os.path.join(self.original_nginx, 'conf'))
        with open(os.path.join(self.original_nginx, 'conf', 'nginx.conf'), 'w') as f:
            f.write('orig_conf')
        with open(os.path.join(self.original_nginx, 'conf', 'tls.key'), 'w') as f:
            f.write('KEYDATA')
        with open(os.path.join(self.original_nginx, 'conf', 'tls.crt'), 'w') as f:
            f.write('CRT')
        # assets nginx with different conf (should be replaced by restore)
        self.assets_nginx = os.path.join(self.assets_dir, 'nginx')
        ensure_dir(os.path.join(self.assets_nginx, 'conf'))
        with open(os.path.join(self.assets_nginx, 'conf', 'nginx.conf'), 'w') as f:
            f.write('new_conf')
        ensure_dir(os.path.join(self.assets_nginx, 'sbin'))
        with open(os.path.join(self.assets_nginx, 'sbin', 'nginx'), 'w') as f:
            f.write('#!/bin/sh\n')
        # generate temp incremental_hosts.ini
        self.config_file = os.path.join(self.tmp, 'incremental_hosts.ini')
        with open(self.config_file, 'w') as f:
            f.write('[all:vars]\n')
            f.write('base_dir={0}\n'.format(self.base_dir))
            f.write('source_file={0}\n'.format(self.assets_dir))
            f.write('enable_nginx=true\n')
            f.write('nginx_install_path=nginx\n')
            f.write('nginx_original_path={0}\n'.format(self.original_nginx))

    def tearDown(self):
        shutil.rmtree(self.tmp, ignore_errors=True)

    def test_full_flow_restore(self):
        app = UpdateDeploymentApp(config_file=self.config_file)
        # override backup path to our temp back_up
        app.backup_base_path = self.backup_dir
        # component mapping: direct assets/nginx path
        component_paths = {'nginx': self.assets_nginx}
        app._deploy_components(component_paths)
        install_conf = os.path.join(self.base_dir, 'nginx', 'conf', 'nginx.conf')
        with open(install_conf, 'r') as f:
            content = f.read()
        self.assertEqual(content, 'orig_conf')
        self.assertTrue(os.path.exists(os.path.join(self.base_dir, 'nginx', 'conf', 'tls.key')))
        self.assertTrue(os.path.exists(os.path.join(self.base_dir, 'nginx', 'conf', 'tls.crt')))


if __name__ == '__main__':
    unittest.main()
