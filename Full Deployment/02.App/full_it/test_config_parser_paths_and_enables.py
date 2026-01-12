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


class TestConfigParserPathsAndEnables(unittest.TestCase):
    def setUp(self):
        self.tmpdir = tempfile.mkdtemp(prefix="cfg_parse_")
        self.hosts = os.path.join(self.tmpdir, 'hosts.ini')

    def tearDown(self):
        shutil.rmtree(self.tmpdir, ignore_errors=True)

    def _write_hosts(self, content):
        with open(self.hosts, 'w', encoding='utf-8') as f:
            f.write(content)

    def test_paths_and_enables(self):
        base_dir = os.path.join(self.tmpdir, 'server_mini')
        assets_dir = os.path.join(self.tmpdir, 'assets')
        os.makedirs(base_dir, exist_ok=True)
        os.makedirs(assets_dir, exist_ok=True)
        self._write_hosts('[all:vars]\n'
                          f'base_dir={base_dir}\n'
                          f'source_file={assets_dir}\n'
                          'enable_miniinfo=true\n'
                          'enable_minimanage=false\n'
                          'miniinfo_install_path=miniinfo\n'
                          'minimanage_install_path=minimanage\n')
        cp = ConfigParser(self.hosts)
        # 启用列表
        enabled = cp.get_enabled_components()
        self.assertIn('miniinfo', enabled)
        self.assertNotIn('minimanage', enabled)
        # 路径解析
        self.assertEqual(cp.get_base_dir(), base_dir)
        self.assertEqual(cp.get_source_file(), assets_dir)
        # 组件安装路径相对 base_dir
        self.assertEqual(cp.get_component_install_path('miniinfo'), os.path.join(base_dir, 'miniinfo'))
        self.assertEqual(cp.get_component_install_path('minimanage'), os.path.join(base_dir, 'minimanage'))
        # 备份路径创建在 back_up/back_up_时间戳
        backup = cp.get_backup_base_path('20260108123456')
        self.assertTrue(backup.endswith('back_up_20260108123456'))
        # db 配置键映射
        cp.vars['db_user'] = 'u1'
        cp.vars['db_password'] = 'p1'
        cp.vars['encrypt_db_user'] = 'eu'
        cp.vars['encrypt_db_password'] = 'ep'
        self.assertEqual(cp.get_db_config('miniinfo')['user'], 'u1')
        self.assertEqual(cp.get_db_config('miniinfo')['password'], 'p1')
        self.assertEqual(cp.get_db_config('message_manage_server')['user'], 'eu')
        self.assertEqual(cp.get_db_config('message_manage_server')['password'], 'ep')


if __name__ == '__main__':
    unittest.main()
