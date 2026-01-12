# -*- coding: utf-8 -*-
import os
import sys
import tarfile
import tempfile
import shutil
import unittest

ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), '..'))
scripts = os.path.join(ROOT, 'scripts')
if scripts not in sys.path:
    sys.path.insert(0, scripts)

from utils import extract_tar_to_dir  # noqa: E402


@unittest.skipIf(os.name == 'nt', "Permission bit checks are unreliable on Windows")
class TestTarPermissionsFull(unittest.TestCase):
    def setUp(self):
        self.tmp = tempfile.mkdtemp()
        self.tar_path = os.path.join(self.tmp, 'app.tar')
        self.target = os.path.join(self.tmp, 'assets_app')
        os.makedirs(self.target)
        # Build a tar with 0777 dir and 0777 executable, 0666 regular file
        with tarfile.open(self.tar_path, 'w') as tf:
            # directory app/
            d = tarfile.TarInfo(name='app')
            d.type = tarfile.DIRTYPE
            d.mode = 0o777
            tf.addfile(d)
            # directory app/bin/
            db = tarfile.TarInfo(name='app/bin')
            db.type = tarfile.DIRTYPE
            db.mode = 0o777
            tf.addfile(db)
            # file app/bin/run.sh (exec)
            run = tarfile.TarInfo(name='app/bin/run.sh')
            run.mode = 0o777
            run.size = len(b'echo ok\n')
            tf.addfile(run, fileobj=BytesIO(b'echo ok\n'))
            # file app/conf/settings.conf (regular)
            dc = tarfile.TarInfo(name='app/conf')
            dc.type = tarfile.DIRTYPE
            dc.mode = 0o777
            tf.addfile(dc)
            conf = tarfile.TarInfo(name='app/conf/settings.conf')
            conf.mode = 0o666
            conf.size = len(b'# conf\n')
            tf.addfile(conf, fileobj=BytesIO(b'# conf\n'))

    def tearDown(self):
        shutil.rmtree(self.tmp, ignore_errors=True)

    def test_permissions_normalized(self):
        extract_tar_to_dir(self.tar_path, self.target)
        app_dir = os.path.join(self.target, 'app')
        bin_dir = os.path.join(app_dir, 'bin')
        run_sh = os.path.join(bin_dir, 'run.sh')
        conf_file = os.path.join(app_dir, 'conf', 'settings.conf')
        # Directories should not be group/other writable and should be executable
        for d in (app_dir, bin_dir):
            mode = os.stat(d).st_mode & 0o777
            self.assertEqual(mode & 0o022, 0, "dirs should not be group/other writable")
            self.assertTrue((mode & 0o111) != 0, "dirs should have execute bits")
            self.assertTrue((mode & 0o200) != 0, "dirs should be owner writable")
        # Executable file should remain executable but not group/other writable
        mode_run = os.stat(run_sh).st_mode & 0o777
        self.assertEqual(mode_run & 0o022, 0, "run.sh should not be group/other writable")
        self.assertTrue((mode_run & 0o100) != 0, "run.sh should be owner executable")
        # Regular file should not be group/other writable and is owner writable
        mode_conf = os.stat(conf_file).st_mode & 0o777
        self.assertEqual(mode_conf & 0o022, 0, "conf should not be group/other writable")
        self.assertTrue((mode_conf & 0o200) != 0, "conf should be owner writable")


# Python2/3 BytesIO
try:
    from io import BytesIO
except ImportError:
    from StringIO import StringIO as BytesIO


if __name__ == '__main__':
    unittest.main()
