#!/usr/bin/env python2
# -*- coding: utf-8 -*-
"""Run all integration tests in full_it using python2."""

from __future__ import print_function
import argparse
import os
import sys
import unittest


def _abs(path):
    return os.path.abspath(path)


def run_suite(start_dir, top_level, pattern, verbosity, failfast):
    loader = unittest.defaultTestLoader
    cwd = os.getcwd()
    try:
        os.chdir(top_level)
        try:
            rel_start = os.path.relpath(start_dir, top_level)
        except Exception:
            rel_start = start_dir
        suite = loader.discover(start_dir=rel_start, pattern=pattern)
    finally:
        os.chdir(cwd)

    runner = unittest.TextTestRunner(verbosity=verbosity, failfast=failfast)
    result = runner.run(suite)
    return 0 if result.wasSuccessful() else 1


def main():
    if sys.version_info[0] != 2:
        sys.exit("Please run this script with python2. Current interpreter: %s" % sys.executable)

    script_dir = _abs(os.path.dirname(__file__))
    default_top = _abs(os.path.join(script_dir, os.pardir))
    default_start = script_dir

    parser = argparse.ArgumentParser(description="Run all integration tests in full_it with python2.")
    parser.add_argument("--start-dir", default=default_start, help="Test start directory (default: full_it)")
    parser.add_argument("--top-level", default=default_top, help="Top level dir for imports (default: 02.App)")
    parser.add_argument("--pattern", default="test*.py", help="Discovery pattern (default: test*.py)")
    parser.add_argument("-v", "--verbosity", type=int, default=2, help="unittest verbosity level")
    parser.add_argument("--failfast", action="store_true", help="Stop on first failure")
    args = parser.parse_args()

    start_dir = _abs(args.start_dir)
    top_level = _abs(args.top_level)

    if top_level not in sys.path:
        sys.path.insert(0, top_level)

    print("Running full_it tests with python2")
    print("  interpreter: %s" % sys.executable)
    print("  start_dir:   %s" % start_dir)
    print("  top_level:   %s" % top_level)
    print("  pattern:     %s" % args.pattern)

    exit_code = run_suite(start_dir, top_level, args.pattern, args.verbosity, args.failfast)
    sys.exit(exit_code)


if __name__ == "__main__":
    main()
