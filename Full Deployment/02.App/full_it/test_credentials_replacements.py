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

from component_deployer.message_manage_server_deployer import update_message_manage_server_config  # noqa: E402
from component_deployer.miniinfo_deployer import update_miniinfo_config  # noqa: E402
from component_deployer.minimanage_deployer import update_minimanage_config  # noqa: E402
from component_deployer.collection_deployer import update_collection_config  # noqa: E402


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


class TestCredentialReplacements(unittest.TestCase):
    def setUp(self):
        self.tmpdir = tempfile.mkdtemp(prefix="cred_replace_")

    def tearDown(self):
        shutil.rmtree(self.tmpdir, ignore_errors=True)

    def _write_file(self, path, content):
        d = os.path.dirname(path)
        if not os.path.exists(d):
            os.makedirs(d)
        try:
            import io
            with io.open(path, 'w', encoding='utf-8') as f:
                f.write(content)
        except Exception:
            with open(path, 'w') as f:
                if isinstance(content, unicode):  # noqa: F821
                    content = content.encode('utf-8')
                f.write(content)

    def _read_file(self, path):
        try:
            import io
            with io.open(path, 'r', encoding='utf-8') as f:
                return f.read()
        except Exception:
            with open(path, 'r') as f:
                data = f.read()
                try:
                    return data.decode('utf-8')
                except Exception:
                    return data

    def test_message_manage_server_password_leading_digit(self):
        comp_root = os.path.join(self.tmpdir, 'message_manage_server')
        conf_file = os.path.join(comp_root, 'message_server', 'conf', 'mainframe.toml')
        self._write_file(conf_file, 'db_url_username = "olduser"\ndb_url_password = "oldpass"\n')

        cfg = ConfigStub(mapping={
            'encrypt_db_user': 'userX',
            'encrypt_db_password': '1m8v+8SRUGu1W5miarPR',
        })

        update_message_manage_server_config(cfg, comp_root, backup_base_path=None)

        out = self._read_file(conf_file)
        self.assertIn('db_url_username = "userX"', out)
        self.assertIn('db_url_password = "1m8v+8SRUGu1W5miarPR"', out)

    def test_miniinfo_user_password_and_paths(self):
        comp_root = os.path.join(self.tmpdir, 'miniinfo')
        conf_file = os.path.join(comp_root, 'conf', 'mini_info.toml')
        self._write_file(conf_file, 'db_url="olduser:password@host"\nsign_url_prefix = "***"\nmini_server_path = "***"\n')

        cfg = ConfigStub(mapping={
            'db_user': 'userY',
            'db_password': '1Abc%Password',
        })

        update_miniinfo_config(cfg, comp_root, backup_base_path=None)

        out = self._read_file(conf_file)
        self.assertIn('db_url="userY:1Abc%Password@', out)
        bin_path = os.path.join(comp_root, 'bin')
        self.assertIn('sign_url_prefix = "{0}"'.format(bin_path), out)
        self.assertIn('mini_server_path = "{0}"'.format(bin_path), out)

    def test_minimanage_user_password_and_dirs(self):
        comp_root = os.path.join(self.tmpdir, 'minimanage')
        conf_file = os.path.join(comp_root, 'conf', 'mini_server.toml')
        self._write_file(conf_file, 'db_url="old:password@host"\ndir = "***"\nupload_dir = "***"\nmini_server_path = "***"\n')

        base_dir = os.path.join(self.tmpdir, 'server_mini')
        miniinfo_install = os.path.join(self.tmpdir, 'miniinfo')
        b = os.path.join(miniinfo_install, 'bin')
        if not os.path.exists(b):
            os.makedirs(b)

        cfg = ConfigStub(mapping={
            'db_user': 'userZ',
            'db_password': '2Pw%',
        }, base_dir=base_dir, component_paths={'miniinfo': miniinfo_install})

        update_minimanage_config(cfg, comp_root, backup_base_path=None)

        out = self._read_file(conf_file)
        self.assertIn('db_url="userZ:2Pw%@', out)
        bin_path = os.path.join(miniinfo_install, 'bin')
        self.assertIn('upload_dir = "{0}"'.format(bin_path), out)
        self.assertIn('mini_server_path = "{0}"'.format(bin_path), out)
        self.assertIn('dir = "{0}"'.format(os.path.join(os.path.dirname(base_dir), 'db_backup')), out)

    def test_collection_user_password(self):
        comp_root = os.path.join(self.tmpdir, 'collection')
        conf_file = os.path.join(comp_root, 'conf', 'collection.toml')
        self._write_file(conf_file, 'DbUrl = "olduser:old@host%"\n')

        cfg = ConfigStub(mapping={
            'db_user': '3user',
            'db_password': '4Pwd',
        })

        update_collection_config(cfg, comp_root, backup_base_path=None)

        out = self._read_file(conf_file)
        self.assertIn('DbUrl = "3user:4Pwd', out)


if __name__ == '__main__':
    unittest.main()
