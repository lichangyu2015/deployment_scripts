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

from component_deployer.nginx_deployer import update_nginx_config  # noqa: E402


class ConfigStub:
    def __init__(self, base_dir=None, component_paths=None):
        self._base_dir = base_dir
        self._component_paths = component_paths or {}

    def get_base_dir(self):
        return self._base_dir

    def get_component_install_path(self, name):
        return self._component_paths.get(name)


class TestNginxVariantsIdempotency(unittest.TestCase):
    def setUp(self):
        self.tmpdir = tempfile.mkdtemp(prefix="nginx_var_")

    def tearDown(self):
        shutil.rmtree(self.tmpdir, ignore_errors=True)

    def _write_file(self, path, content):
        d = os.path.dirname(path)
        if not os.path.exists(d):
            os.makedirs(d)
        with open(path, 'w', encoding='utf-8') as f:
            f.write(content)

    def _read_file(self, path):
        with open(path, 'r', encoding='utf-8') as f:
            return f.read()

    def _make_nginx_component(self):
        comp_root = os.path.join(self.tmpdir, 'nginx')
        # sbin/nginx 文件存在
        sbin = os.path.join(comp_root, 'sbin')
        os.makedirs(sbin, exist_ok=True)
        self._write_file(os.path.join(sbin, 'nginx'), '')
        return comp_root

    def test_location_variants_and_idempotency(self):
        comp_root = self._make_nginx_component()
        conf_file = os.path.join(comp_root, 'conf', 'nginx.conf')
        self._write_file(conf_file, (
            'server {\n'
            '  location ^~ /file/ {\n'
            '    root  /old/a;\n'
            '  }\n'
            '  location = /file/ {\n'
            '    root /old/b;\n'
            '  }\n'
            '  location /.well-known/pki-validation/ {\n'
            '    root /old/base;\n'
            '  }\n'
            '  location /minitrade {\n'
            '    alias /old/simulateTrade/;\n'
            '  }\n'
            '}\n'
        ))
        base_dir = os.path.join(self.tmpdir, 'server_mini')
        miniinfo = os.path.join(self.tmpdir, 'miniinfo')
        simulate_trade = os.path.join(self.tmpdir, 'simulateTrade')
        os.makedirs(os.path.join(miniinfo, 'bin'), exist_ok=True)
        os.makedirs(simulate_trade, exist_ok=True)
        cfg = ConfigStub(base_dir=base_dir, component_paths={'miniinfo': miniinfo, 'simulateTrade': simulate_trade})
        update_nginx_config(cfg, comp_root, deploy_mode='full')
        out1 = self._read_file(conf_file)
        # 再次执行应保持同一结果（幂等）
        update_nginx_config(cfg, comp_root, deploy_mode='full')
        out2 = self._read_file(conf_file)
        self.assertEqual(out1, out2)
        # 检查替换结果
        target_root = os.path.join(miniinfo, 'bin')
        self.assertTrue(out1.count('root  {0}'.format(target_root)) >= 2)
        self.assertIn('root  {0}'.format(base_dir), out1)
        sim_path = simulate_trade if simulate_trade.endswith('/') else simulate_trade + '/'
        self.assertIn('alias {0}'.format(sim_path), out1)


if __name__ == '__main__':
    unittest.main()
