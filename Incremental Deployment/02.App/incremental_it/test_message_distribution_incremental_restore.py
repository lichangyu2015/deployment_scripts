#!/usr/bin/env python
# -*- coding: utf-8 -*-
import os
import sys
import tempfile
import shutil
import unittest

BASE_DIR = os.path.dirname(os.path.abspath(__file__))
APP_DIR = os.path.abspath(os.path.join(BASE_DIR, '..'))
UPDATE_SCRIPTS = os.path.join(APP_DIR, 'incremental_scripts')
if UPDATE_SCRIPTS not in sys.path:
    sys.path.insert(0, UPDATE_SCRIPTS)

import incremental_deploy_app as ida  # noqa: E402
from incremental_deploy_app import UpdateDeploymentApp  # noqa: E402


class patch_attr(object):
    def __init__(self, obj, name, value):
        self.obj = obj
        self.name = name
        self.value = value
        self._had = False
        self._old = None

    def __enter__(self):
        self._had = hasattr(self.obj, self.name)
        if self._had:
            self._old = getattr(self.obj, self.name)
        setattr(self.obj, self.name, self.value)
        return self

    def __exit__(self, exc_type, exc, tb):
        if self._had:
            setattr(self.obj, self.name, self._old)
        else:
            try:
                delattr(self.obj, self.name)
            except Exception:
                pass


class capture_stdout(object):
    def __init__(self):
        self._old = None
        try:
            import io
            self.buf = io.StringIO()
        except Exception:
            class _Buf(object):
                def __init__(self):
                    self._s = []
                def write(self, s):
                    self._s.append(s)
                def getvalue(self):
                    return ''.join(self._s)
            self.buf = _Buf()

    def __enter__(self):
        import sys as _sys
        self._old = _sys.stdout
        _sys.stdout = self.buf
        return self.buf

    def __exit__(self, exc_type, exc, tb):
        import sys as _sys
        _sys.stdout = self._old


class TestMessageDistributionIncrementalRestore(unittest.TestCase):
    def setUp(self):
        self.tmpdir = tempfile.mkdtemp()
        self.assets_dir = os.path.join(self.tmpdir, 'assets')
        self.base_dir = os.path.join(self.tmpdir, 'base')
        self.original_root = os.path.join(self.tmpdir, 'original')
        os.makedirs(self.assets_dir)
        os.makedirs(self.original_root)
        os.makedirs(self.base_dir)

        # 构造 message_distribution 新版本（assets 中）
        self.assets_msg = os.path.join(self.assets_dir, 'message_distribution', 'server_message_distribution')
        os.makedirs(os.path.join(self.assets_msg, 'conf'))
        os.makedirs(os.path.join(self.assets_msg, 'log'))
        os.makedirs(os.path.join(self.assets_msg, 'bin', '_log'))
        with open(os.path.join(self.assets_msg, 'new.txt'), 'w') as f:
            f.write('new-msg-dist')

        # 构造旧版本（original 中）以便备份
        self.orig_msg = os.path.join(self.original_root, 'message_distribution', 'server_message_distribution')
        os.makedirs(os.path.join(self.orig_msg, 'conf'))
        os.makedirs(os.path.join(self.orig_msg, 'log'))
        os.makedirs(os.path.join(self.orig_msg, 'bin', '_log'))
        with open(os.path.join(self.orig_msg, 'conf', 'orig.conf'), 'w') as f:
            f.write('orig_conf')
        with open(os.path.join(self.orig_msg, 'log', 'orig.log'), 'w') as f:
            f.write('orig_log')
        with open(os.path.join(self.orig_msg, 'bin', '_log', 'orig.txt'), 'w') as f:
            f.write('orig_bin_log')

        # 配置文件
        self.config_path = os.path.join(self.tmpdir, 'incremental_hosts.ini')
        with open(self.config_path, 'w') as cfg:
            cfg.write('[all:vars]\n')
            cfg.write('base_dir={0}\n'.format(self.base_dir))
            cfg.write('source_file={0}\n'.format(self.assets_dir))
            for name in ['message_distribution']:
                cfg.write('enable_{0}=true\n'.format(name))
            cfg.write('message_distribution_install_path=message_distribution\n')
            # original_path 相对 base_dir（指向我们 original_root 下的路径）
            rel_orig = os.path.relpath(os.path.join(self.original_root, 'message_distribution'), self.base_dir)
            cfg.write('message_distribution_original_path={0}\n'.format(rel_orig))

    def tearDown(self):
        shutil.rmtree(self.tmpdir, ignore_errors=True)

    def test_incremental_restore_message_distribution(self):
        app = UpdateDeploymentApp(config_file=self.config_path)

        created_backup = []
        def fake_backup_path(ts):
            path = os.path.join(self.tmpdir, 'back_up', 'back_up_{0}'.format(ts))
            created_backup.append(path)
            return path
        app.config.get_backup_base_path = fake_backup_path

        with patch_attr(ida, 'input', lambda prompt='': 'yes'), capture_stdout() as buf:
            app.run()
        out = buf.getvalue()
        self.assertIn('==== 开始处理组件: message_distribution ====', out)

        # 新版本文件复制到安装目录
        install_path = os.path.join(self.base_dir, 'message_distribution')
        self.assertTrue(os.path.exists(os.path.join(install_path, 'server_message_distribution', 'new.txt')))
        # 还原备份的 conf/log/bin/_log
        self.assertTrue(os.path.exists(os.path.join(install_path, 'server_message_distribution', 'conf', 'orig.conf')))
        self.assertTrue(os.path.exists(os.path.join(install_path, 'server_message_distribution', 'log', 'orig.log')))
        self.assertTrue(os.path.exists(os.path.join(install_path, 'server_message_distribution', 'bin', '_log', 'orig.txt')))

        # 备份目录存在，并且包含 message_distribution 的备份
        self.assertTrue(len(created_backup) >= 1)
        backup_dir = os.path.join(created_backup[0], 'message_distribution')
        self.assertTrue(os.path.exists(backup_dir))
        self.assertTrue(os.path.exists(os.path.join(backup_dir, 'server_message_distribution', 'conf', 'orig.conf')))


if __name__ == '__main__':
    unittest.main()
