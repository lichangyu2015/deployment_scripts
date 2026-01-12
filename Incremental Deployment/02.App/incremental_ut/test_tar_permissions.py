# -*- coding: utf-8 -*-
import os
import sys
import tarfile
import tempfile
import shutil
import unittest

ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), '..'))
INC = os.path.join(ROOT, 'incremental_scripts')
if INC not in sys.path:
    sys.path.insert(0, INC)

from utils import extract_tar_to_dir  # noqa: E402


@unittest.skipIf(os.name == 'nt', "Permission bit checks are unreliable on Windows")
class TestTarPermissionsIncremental(unittest.TestCase):
    def setUp(self):
        self.tmp = tempfile.mkdtemp()
        self.tar_path = os.path.join(self.tmp, 'app.tar')
        self.target = os.path.join(self.tmp, 'assets_app')
        os.makedirs(self.target)
        with tarfile.open(self.tar_path, 'w') as tf:
            d = tarfile.TarInfo(name='app')
            d.type = tarfile.DIRTYPE
            d.mode = 0o777
            tf.addfile(d)
            # dir
            dd = tarfile.TarInfo(name='app/lib')
            dd.type = tarfile.DIRTYPE
            dd.mode = 0o777
            tf.addfile(dd)
            # regular file
            f = tarfile.TarInfo(name='app/lib/data.txt')
            f.mode = 0o666
            f.size = len(b'abc')
            tf.addfile(f, fileobj=BytesIO(b'abc'))

    def tearDown(self):
        shutil.rmtree(self.tmp, ignore_errors=True)

    def test_permissions_normalized_incremental(self):
        extract_tar_to_dir(self.tar_path, self.target)
        app_dir = os.path.join(self.target, 'app')
        lib_dir = os.path.join(app_dir, 'lib')
        data_file = os.path.join(lib_dir, 'data.txt')
        for d in (app_dir, lib_dir):
            mode = os.stat(d).st_mode & 0o777
            self.assertEqual(mode & 0o022, 0)
            self.assertTrue((mode & 0o111) != 0)
            self.assertTrue((mode & 0o200) != 0)
        mode_data = os.stat(data_file).st_mode & 0o777
        self.assertEqual(mode_data & 0o022, 0)
        self.assertTrue((mode_data & 0o200) != 0)


try:
    from io import BytesIO
except ImportError:
    from StringIO import StringIO as BytesIO


if __name__ == '__main__':
    unittest.main()
