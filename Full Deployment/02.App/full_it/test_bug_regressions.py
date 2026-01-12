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
from component_deployer.control_script_deployer import update_control_script_config  # noqa: E402


class ConfigStub:
    def __init__(self, mapping=None):
        self.mapping = mapping or {}

    def get(self, key, default=None):
        return self.mapping.get(key, default)


class TestBugRegressions(unittest.TestCase):
    def setUp(self):
        self.tmpdir = tempfile.mkdtemp(prefix="bug_regress_")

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

    def test_encrypted_password_replacement_with_spaces_and_comment(self):
        # 配置行包含前导空格与注释，密码含特殊字符
        comp_root = os.path.join(self.tmpdir, 'message_manage_server')
        conf_file = os.path.join(comp_root, 'message_server', 'conf', 'mainframe.toml')
        self._write_file(conf_file, '  db_url_username = "old"   # comment\n  db_url_password = "oldpass"   # tail\n')
        cfg = ConfigStub(mapping={
            'encrypt_db_user': 'encUser',
            'encrypt_db_password': '1A+%P@ss',
        })
        update_message_manage_server_config(cfg, comp_root, backup_base_path=None)
        out = self._read_file(conf_file)
        self.assertIn('db_url_username = "encUser"', out)
        self.assertIn('db_url_password = "1A+%P@ss"', out)

    def test_encrypted_password_missing_no_change(self):
        # 缺少 encrypt_db_password 时，仍应替换用户名，密码保持原值不变。
        comp_root = os.path.join(self.tmpdir, 'message_manage_server2')
        conf_file = os.path.join(comp_root, 'message_server', 'conf', 'mainframe.toml')
        self._write_file(conf_file, 'db_url_username = "oldU"\ndb_url_password = "oldP"\n')
        cfg = ConfigStub(mapping={'encrypt_db_user': 'Unew'})
        update_message_manage_server_config(cfg, comp_root, backup_base_path=None)
        out = self._read_file(conf_file)
        self.assertIn('db_url_username = "Unew"', out)
        self.assertIn('db_url_password = "oldP"', out)

    def test_control_script_flatten_preserve_contents(self):
        # 构造嵌套目录，含文件与子目录，确保扁平化后内容保留
        comp_root = os.path.join(self.tmpdir, 'control_script')
        nested = os.path.join(comp_root, 'control_script')
        subdir = os.path.join(nested, 'sub')
        if not os.path.exists(subdir):
            os.makedirs(subdir)
        self._write_file(os.path.join(nested, 'file_root.txt'), 'root')
        self._write_file(os.path.join(subdir, 'file_sub.txt'), 'sub')

        update_control_script_config(ConfigStub({}), comp_root)

        # 扁平化后：嵌套目录清理，文件与子目录提升到 comp_root
        self.assertFalse(os.path.exists(nested))
        self.assertTrue(os.path.exists(os.path.join(comp_root, 'file_root.txt')))
        self.assertTrue(os.path.exists(os.path.join(comp_root, 'sub', 'file_sub.txt')))


if __name__ == '__main__':
    unittest.main()
