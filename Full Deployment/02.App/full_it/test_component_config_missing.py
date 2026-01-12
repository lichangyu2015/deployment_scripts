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

from component_deployer.miniinfo_deployer import update_miniinfo_config  # noqa: E402
from component_deployer.minimanage_deployer import update_minimanage_config  # noqa: E402
from component_deployer.collection_deployer import update_collection_config  # noqa: E402
from component_deployer.message_manage_server_deployer import update_message_manage_server_config  # noqa: E402

class ConfigStub:
    def __init__(self, mapping=None, base_dir=None, component_paths=None):
        self.mapping = mapping or {}
        self._base_dir = base_dir
        self._component_paths = component_paths or {}

    def get(self, key, default=None):
        return self.mapping.get(key, default)

    def get_base_dir(self):
        return self._base_dir

    def get_component_install_path(self, name):
        return self._component_paths.get(name)


class TestComponentConfigMissing(unittest.TestCase):
    def setUp(self):
        self.tmpdir = tempfile.mkdtemp(prefix="comp_missing_")

    def tearDown(self):
        shutil.rmtree(self.tmpdir, ignore_errors=True)

    def test_miniinfo_missing_conf_exit(self):
        root = os.path.join(self.tmpdir, 'miniinfo')
        os.makedirs(os.path.join(root, 'conf'), exist_ok=True)
        cfg = ConfigStub(mapping={'db_user': 'u', 'db_password': 'p'})
        # 删除文件，触发退出
        conf_file = os.path.join(root, 'conf', 'mini_info.toml')
        if os.path.exists(conf_file):
            os.remove(conf_file)
        with self.assertRaises(SystemExit):
            update_miniinfo_config(cfg, root, None)

    def test_minimanage_missing_conf_exit(self):
        root = os.path.join(self.tmpdir, 'minimanage')
        os.makedirs(os.path.join(root, 'conf'), exist_ok=True)
        cfg = ConfigStub(mapping={'db_user': 'u', 'db_password': 'p', 'base_dir': os.path.join(self.tmpdir, 'server_mini'), 'miniinfo': os.path.join(self.tmpdir, 'miniinfo')})
        conf_file = os.path.join(root, 'conf', 'mini_server.toml')
        if os.path.exists(conf_file):
            os.remove(conf_file)
        with self.assertRaises(SystemExit):
            update_minimanage_config(cfg, root, None)

    def test_collection_missing_conf_exit(self):
        root = os.path.join(self.tmpdir, 'collection')
        os.makedirs(os.path.join(root, 'conf'), exist_ok=True)
        cfg = ConfigStub(mapping={'db_user': 'u', 'db_password': 'p'})
        conf_file = os.path.join(root, 'conf', 'collection.toml')
        if os.path.exists(conf_file):
            os.remove(conf_file)
        with self.assertRaises(SystemExit):
            update_collection_config(cfg, root, None)

    def test_message_manage_server_missing_conf_exit(self):
        root = os.path.join(self.tmpdir, 'message_manage_server')
        os.makedirs(os.path.join(root, 'message_server', 'conf'), exist_ok=True)
        cfg = ConfigStub(mapping={'encrypt_db_user': 'eu', 'encrypt_db_password': 'ep'})
        conf_file = os.path.join(root, 'message_server', 'conf', 'mainframe.toml')
        if os.path.exists(conf_file):
            os.remove(conf_file)
        with self.assertRaises(SystemExit):
            update_message_manage_server_config(cfg, root, None)


if __name__ == '__main__':
    unittest.main()
