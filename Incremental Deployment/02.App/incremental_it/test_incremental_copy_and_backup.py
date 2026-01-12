#!/usr/bin/env python
# -*- coding: utf-8 -*-
import os
import sys
import tempfile
import shutil
import unittest
try:
    import io  # Py3
    StringIO = io.StringIO
except Exception:
    try:
        from StringIO import StringIO  # Py2
    except Exception:
        StringIO = None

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


class TestIncrementalCopyAndBackup(unittest.TestCase):
    def setUp(self):
        self.tmpdir = tempfile.mkdtemp()
        self.assets_dir = os.path.join(self.tmpdir, 'assets')
        self.base_dir = os.path.join(self.tmpdir, 'base')
        self.original_dir = os.path.join(self.tmpdir, 'original', 'collection')
        if not os.path.exists(os.path.join(self.assets_dir, 'collection')):
            os.makedirs(os.path.join(self.assets_dir, 'collection'))
        if not os.path.exists(self.original_dir):
            os.makedirs(self.original_dir)
        # 新版本文件
        with open(os.path.join(self.assets_dir, 'collection', 'new.txt'), 'w') as f:
            f.write('new')
        # 原始文件（备份源）
        with open(os.path.join(self.original_dir, 'old.txt'), 'w') as f:
            f.write('old')

        # 生成临时配置
        self.config_path = os.path.join(self.tmpdir, 'incremental_hosts.ini')
        with open(self.config_path, 'w') as cfg:
            cfg.write('[all:vars]\n')
            cfg.write('base_dir={0}\n'.format(self.base_dir))
            cfg.write('source_file={0}\n'.format(self.assets_dir))
            cfg.write('enable_collection=true\n')
            cfg.write('collection_install_path={0}\n'.format(os.path.join(self.base_dir, 'collection')))
            cfg.write('collection_original_path={0}\n'.format(self.original_dir))
            cfg.write('enable_message_manage_server=false\n')
            cfg.write('enable_message_distribution=false\n')
            cfg.write('enable_miniinfo=false\n')
            cfg.write('enable_minimanage=false\n')
            cfg.write('enable_control_script=false\n')
            cfg.write('enable_nginx=false\n')
            cfg.write('enable_simulateTrade=false\n')

    def tearDown(self):
        shutil.rmtree(self.tmpdir, ignore_errors=True)

    def test_incremental_runs_and_backups(self):
        app = UpdateDeploymentApp(config_file=self.config_path)

        created_backup = []

        def fake_backup_path(ts):
            path = os.path.join(self.tmpdir, 'backups', 'back_up_{0}'.format(ts))
            created_backup.append(path)
            return path

        # 覆盖备份目录到临时目录，避免污染仓库
        app.config.get_backup_base_path = fake_backup_path

        with patch_attr(ida, 'input', lambda prompt='': 'yes'):
            app.run()

        # 安装目录应包含新文件
        install_file = os.path.join(self.base_dir, 'collection', 'new.txt')
        self.assertTrue(os.path.exists(install_file))

        # 备份目录应存在且包含旧文件
        self.assertTrue(app.backup_base_path)
        self.assertTrue(os.path.exists(app.backup_base_path))
        backup_old = os.path.join(app.backup_base_path, 'collection', 'old.txt')
        self.assertTrue(os.path.exists(backup_old))


class TestIncrementalMultiComponents(unittest.TestCase):
    def setUp(self):
        self.tmpdir = tempfile.mkdtemp()
        self.assets_dir = os.path.join(self.tmpdir, 'assets')
        self.base_dir = os.path.join(self.tmpdir, 'base')
        self.original_root = os.path.join(self.tmpdir, 'original')

        if not os.path.exists(self.assets_dir):
            os.makedirs(self.assets_dir)
        if not os.path.exists(self.original_root):
            os.makedirs(self.original_root)

        def make_component(name, asset_subdir, original_subdir, extra_original=None):
            asset_path = os.path.join(self.assets_dir, asset_subdir)
            original_path = os.path.join(self.original_root, original_subdir)
            if not os.path.exists(asset_path):
                os.makedirs(asset_path)
            if not os.path.exists(original_path):
                os.makedirs(original_path)
            with open(os.path.join(asset_path, 'new.txt'), 'w') as f:
                f.write('new-{0}'.format(name))
            with open(os.path.join(original_path, 'old.txt'), 'w') as f:
                f.write('old-{0}'.format(name))
            if extra_original:
                for relpath in extra_original:
                    full = os.path.join(original_path, relpath)
                    d = os.path.dirname(full)
                    if not os.path.exists(d):
                        os.makedirs(d)
                    with open(full, 'w') as f:
                        f.write('old-{0}'.format(name))
            return asset_path, original_path

        # 定义各组件的资产与原始路径（simulateTrade 资产目录名为 simulateTrade）
        self.paths = {}
        self.paths['message_manage_server'] = make_component('mms', 'message_manage_server', 'message_manage_server')
        self.paths['message_distribution'] = make_component('md', 'message_distribution', 'message_distribution')
        self.paths['miniinfo'] = make_component('miniinfo', 'miniinfo', 'miniinfo', extra_original=['conf/dummy', 'bin/log/dummy'])
        self.paths['minimanage'] = make_component('minimanage', 'minimanage', 'minimanage', extra_original=['conf/dummy', 'bin/log/dummy'])
        self.paths['control_script'] = make_component('control_script', 'control_script', 'control_script')
        self.paths['collection'] = make_component('collection', 'collection', 'collection', extra_original=['conf/dummy'])
        self.paths['nginx'] = make_component('nginx', 'nginx', 'nginx', extra_original=['conf/nginx.conf', 'logs/dummy'])
        self.paths['simulateTrade'] = make_component('simulateTrade', 'simulateTrade', os.path.join('minitrade', 'simulateTrade'))

        # 生成临时配置，启用全部组件
        self.config_path = os.path.join(self.tmpdir, 'incremental_hosts.ini')
        with open(self.config_path, 'w') as cfg:
            cfg.write('[all:vars]\n')
            cfg.write('base_dir={0}\n'.format(self.base_dir))
            cfg.write('source_file={0}\n'.format(self.assets_dir))
            cfg.write('backup_base_path={0}\n'.format(os.path.join(self.tmpdir, 'backups')))  # 根目录，子目录由脚本加时间戳
            for name in [
                'message_manage_server', 'message_distribution', 'miniinfo', 'minimanage',
                'control_script', 'collection', 'nginx', 'simulateTrade'
            ]:
                cfg.write('enable_{0}=true\n'.format(name))
                cfg.write('{0}_install_path={1}\n'.format(name, name if name != 'simulateTrade' else 'minitrade/simulateTrade'))
                cfg.write('{0}_original_path={1}\n'.format(name, os.path.relpath(self.paths[name][1], self.base_dir)))

    def tearDown(self):
        shutil.rmtree(self.tmpdir, ignore_errors=True)

    def test_multi_components_backup_and_install(self):
        app = UpdateDeploymentApp(config_file=self.config_path)

        created_backup = []

        def fake_backup_path(ts):
            path = os.path.join(self.tmpdir, 'backups', 'back_up_{0}'.format(ts))
            created_backup.append(path)
            return path

        app.config.get_backup_base_path = fake_backup_path

        with patch_attr(ida, 'input', lambda prompt='': 'yes'):
            app.run()

        # 校验安装目录包含新文件
        install_checks = {
            'message_manage_server': os.path.join(self.base_dir, 'message_manage_server', 'new.txt'),
            'message_distribution': os.path.join(self.base_dir, 'message_distribution', 'new.txt'),
            'miniinfo': os.path.join(self.base_dir, 'miniinfo', 'new.txt'),
            'minimanage': os.path.join(self.base_dir, 'minimanage', 'new.txt'),
            'control_script': os.path.join(self.base_dir, 'control_script', 'new.txt'),
            'collection': os.path.join(self.base_dir, 'collection', 'new.txt'),
            'nginx': os.path.join(self.base_dir, 'nginx', 'new.txt'),
            'simulateTrade': os.path.join(self.base_dir, 'minitrade', 'simulateTrade', 'new.txt'),
        }
        for comp, path in install_checks.items():
            self.assertTrue(os.path.exists(path), msg="install missing for {0}".format(comp))

        # 备份目录应存在且包含旧文件
        self.assertTrue(app.backup_base_path)
        self.assertTrue(os.path.exists(app.backup_base_path))
        backup_checks = {
            'message_manage_server': os.path.join(app.backup_base_path, 'message_manage_server', 'old.txt'),
            'message_distribution': os.path.join(app.backup_base_path, 'message_distribution', 'old.txt'),
            'miniinfo': os.path.join(app.backup_base_path, 'miniinfo', 'old.txt'),
            'minimanage': os.path.join(app.backup_base_path, 'minimanage', 'old.txt'),
            'control_script': os.path.join(app.backup_base_path, 'control_script', 'old.txt'),
            'collection': os.path.join(app.backup_base_path, 'collection', 'old.txt'),
            'nginx': os.path.join(app.backup_base_path, 'nginx', 'old.txt'),
            'simulateTrade': os.path.join(app.backup_base_path, 'simulateTrade', 'old.txt'),
        }
        for comp, path in backup_checks.items():
            self.assertTrue(os.path.exists(path), msg="backup missing for {0}".format(comp))


if __name__ == '__main__':
    unittest.main()
