#!/usr/bin/env python
# -*- coding: utf-8 -*-
import os
import sys
import tempfile
import shutil
import unittest
import sys as _sys
if _sys.version_info[0] < 3:
    try:
        from StringIO import StringIO  # Py2 prefers bytes buffer
    except Exception:
        StringIO = None
else:
    import io
    StringIO = io.StringIO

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
        self.buf = StringIO() if StringIO is not None else None

    def __enter__(self):
        import sys as _sys
        self._old = _sys.stdout
        if self.buf is None:
            # 最低限度兜底：创建一个可写的假对象
            class _Buf(object):
                def __init__(self):
                    self._s = []
                def write(self, s):
                    self._s.append(s)
                def getvalue(self):
                    return ''.join(self._s)
            self.buf = _Buf()
        _sys.stdout = self.buf
        return self.buf

    def __exit__(self, exc_type, exc, tb):
        import sys as _sys
        _sys.stdout = self._old


class TestIncrementalRestoreAndLogging(unittest.TestCase):
    def setUp(self):
        self.tmpdir = tempfile.mkdtemp()
        self.assets_dir = os.path.join(self.tmpdir, 'assets')
        self.base_dir = os.path.join(self.tmpdir, 'base')
        self.original_root = os.path.join(self.tmpdir, 'original')
        if not os.path.exists(self.assets_dir):
            os.makedirs(self.assets_dir)
        if not os.path.exists(self.original_root):
            os.makedirs(self.original_root)

        def make_comp(name, asset_rel, orig_rel, extra=None):
            a = os.path.join(self.assets_dir, asset_rel)
            o = os.path.join(self.original_root, orig_rel)
            if not os.path.exists(a):
                os.makedirs(a)
            if not os.path.exists(o):
                os.makedirs(o)
            # 新版本
            with open(os.path.join(a, 'new.txt'), 'w') as f:
                f.write('new-'+name)
            # 旧版本
            with open(os.path.join(o, 'old.txt'), 'w') as f:
                f.write('old-'+name)
            if extra:
                for rel in extra:
                    full = os.path.join(o, rel)
                    d = os.path.dirname(full)
                    if not os.path.exists(d):
                        os.makedirs(d)
                    with open(full, 'w') as f:
                        f.write('old-'+name)
            return a, o

        # 组件构造
        self.paths = {}
        self.paths['miniinfo'] = make_comp('miniinfo', 'miniinfo', 'miniinfo', extra=['conf/dummy', 'bin/log/dummy'])
        self.paths['minimanage'] = make_comp('minimanage', 'minimanage', 'minimanage', extra=['conf/dummy', 'bin/log/dummy'])
        self.paths['collection'] = make_comp('collection', 'collection', 'collection', extra=['conf/dummy'])
        self.paths['message_manage_server'] = make_comp('mms', 'message_manage_server', 'message_manage_server', extra=['message_server/conf/dummy', 'message_server/log/dummy'])
        self.paths['simulateTrade'] = make_comp('simulateTrade', 'simulateTrade', os.path.join('minitrade','simulateTrade'))

        # 预置安装目录存在陈旧文件，验证“清空再复制”
        stale = os.path.join(self.base_dir, 'simulateTrade')
        if not os.path.exists(stale):
            os.makedirs(stale)
        with open(os.path.join(stale, 'stale.txt'), 'w') as f:
            f.write('stale')

        # 配置
        self.config_path = os.path.join(self.tmpdir, 'incremental_hosts.ini')
        with open(self.config_path, 'w') as cfg:
            cfg.write('[all:vars]\n')
            cfg.write('base_dir={0}\n'.format(self.base_dir))
            cfg.write('source_file={0}\n'.format(self.assets_dir))
            cfg.write('backup_base_path={0}\n'.format(os.path.join(self.tmpdir, 'backups')))
            for name in ['miniinfo','minimanage','collection','message_manage_server','simulateTrade']:
                cfg.write('enable_{0}=true\n'.format(name))
            cfg.write('miniinfo_install_path=miniinfo\n')
            cfg.write('miniinfo_original_path={0}\n'.format(os.path.relpath(self.paths['miniinfo'][1], self.base_dir)))
            cfg.write('minimanage_install_path=minimanage\n')
            cfg.write('minimanage_original_path={0}\n'.format(os.path.relpath(self.paths['minimanage'][1], self.base_dir)))
            cfg.write('collection_install_path=collection\n')
            cfg.write('collection_original_path={0}\n'.format(os.path.relpath(self.paths['collection'][1], self.base_dir)))
            cfg.write('message_manage_server_install_path=message_manage_server\n')
            cfg.write('message_manage_server_original_path={0}\n'.format(os.path.relpath(self.paths['message_manage_server'][1], self.base_dir)))
            cfg.write('simulateTrade_install_path=minitrade/simulateTrade\n')
            cfg.write('simulateTrade_original_path={0}\n'.format(os.path.relpath(self.paths['simulateTrade'][1], self.base_dir)))

    def tearDown(self):
        shutil.rmtree(self.tmpdir, ignore_errors=True)

    def test_restore_and_logs(self):
        app = UpdateDeploymentApp(config_file=self.config_path)

        created_backup = []
        def fake_backup_path(ts):
            path = os.path.join(self.tmpdir, 'backups', 'back_up_{0}'.format(ts))
            created_backup.append(path)
            return path
        app.config.get_backup_base_path = fake_backup_path

        with patch_attr(ida, 'input', lambda prompt='': 'yes'), capture_stdout() as _buf:
            app.run()

        out = _buf.getvalue()
        # 日志包含组件起始与复制来源/目标
        self.assertIn('==== 开始处理组件: miniinfo ====', out)
        self.assertIn('复制组件文件:', out)

        # 安装应包含新文件，且 simulateTrade 的陈旧文件被清理
        self.assertTrue(os.path.exists(os.path.join(self.base_dir,'miniinfo','new.txt')))
        self.assertTrue(os.path.exists(os.path.join(self.base_dir,'minimanage','new.txt')))
        self.assertTrue(os.path.exists(os.path.join(self.base_dir,'collection','new.txt')))
        self.assertTrue(os.path.exists(os.path.join(self.base_dir,'message_manage_server','new.txt')))
        self.assertTrue(os.path.exists(os.path.join(self.base_dir,'minitrade','simulateTrade','new.txt')))
        self.assertFalse(os.path.exists(os.path.join(self.base_dir,'simulateTrade','stale.txt')))  # 已清空

        # 还原校验：miniinfo/minimanage conf 与 log；collection conf；mms message_server/conf 与 log
        self.assertTrue(os.path.exists(os.path.join(self.base_dir,'miniinfo','conf','dummy')))
        self.assertTrue(os.path.exists(os.path.join(self.base_dir,'miniinfo','bin','log','dummy')))
        self.assertTrue(os.path.exists(os.path.join(self.base_dir,'minimanage','conf','dummy')))
        self.assertTrue(os.path.exists(os.path.join(self.base_dir,'minimanage','bin','log','dummy')))
        self.assertTrue(os.path.exists(os.path.join(self.base_dir,'collection','conf','dummy')))
        self.assertTrue(os.path.exists(os.path.join(self.base_dir,'message_manage_server','message_server','conf','dummy')))
        self.assertTrue(os.path.exists(os.path.join(self.base_dir,'message_manage_server','message_server','log','dummy')))


if __name__ == '__main__':
    unittest.main()
