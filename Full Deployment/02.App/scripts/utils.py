#!/usr/bin/env python
# -*- coding: utf-8 -*-
"""
工具模块 - 提供系统检测、文件操作等通用功能
兼容Python2和Python3
"""

import os
import sys
import platform
import shutil
import subprocess
import re
import time
import zipfile
import tarfile
import getpass


# Python2/3兼容 open（支持 encoding）
try:
    import io
except ImportError:
    io = None

def compat_open(filename, mode='r', encoding=None):
    if io is not None and encoding is not None:
        return io.open(filename, mode, encoding=encoding)
    return open(filename, mode)

# Python2/3兼容性处理
try:
    import configparser
except ImportError:
    import ConfigParser as configparser

try:
    input = raw_input  # Python2兼容
except NameError:
    pass  # Python3

try:
    from io import StringIO
except ImportError:
    from StringIO import StringIO


class Colors:
    """终端颜色定义"""
    RED = '\033[0;31m'
    GREEN = '\033[0;32m'
    YELLOW = '\033[1;33m'
    BLUE = '\033[0;34m'
    NC = '\033[0m'  # No Color


def print_info(msg):
    """打印信息"""
    print("{0}[INFO]{1} {2}".format(Colors.BLUE, Colors.NC, msg))


def print_success(msg):
    """打印成功信息"""
    print("{0}[SUCCESS]{1} {2}".format(Colors.GREEN, Colors.NC, msg))


def print_warning(msg):
    """打印警告信息"""
    print("{0}[WARNING]{1} {2}".format(Colors.YELLOW, Colors.NC, msg))


def print_error(msg):
    """打印错误信息"""
    print("{0}[ERROR]{1} {2}".format(Colors.RED, Colors.NC, msg))


def get_system_arch():
    """获取系统架构"""
    arch = platform.machine()
    # 标准化架构名称
    if arch in ('x86_64', 'amd64', 'x64'):
        return 'x86_64'
    elif arch in ('aarch64', 'arm64'):
        return 'aarch64'
    elif arch in ('i686', 'i386', 'i586'):
        return 'x86_64'  # 兼容处理
    else:
        return arch


def get_system_os():
    """获取操作系统类型"""
    system = platform.system().lower()
    if system == 'linux':
        return 'linux'
    elif system == 'windows':
        return 'windows'
    else:
        return 'linux'  # 默认返回linux


def ensure_dir(path):
    """确保目录存在，不存在则创建"""
    if not os.path.exists(path):
        os.makedirs(path)
    elif not os.path.isdir(path):
        raise OSError("路径存在但不是目录: {0}".format(path))


def remove_dir(path):
    """删除目录"""
    if os.path.exists(path):
        if os.path.isdir(path):
            shutil.rmtree(path)
        else:
            os.remove(path)


def copy_tree(src, dst):
    """递归复制目录树（尽量保留源目录权限）"""
    if not os.path.exists(src):
        raise OSError("源目录不存在: {0}".format(src))

    if os.path.isdir(src):
        if not os.path.exists(dst):
            os.makedirs(dst)
        # 尝试复制目录的权限等属性
        try:
            shutil.copystat(src, dst)
        except Exception:
            pass
        for item in os.listdir(src):
            src_path = os.path.join(src, item)
            dst_path = os.path.join(dst, item)
            if os.path.isdir(src_path):
                copy_tree(src_path, dst_path)
            else:
                shutil.copy2(src_path, dst_path)
    else:
        shutil.copy2(src, dst)


def is_dir_empty(path):
    """检查目录是否为空"""
    if not os.path.exists(path):
        return True
    if not os.path.isdir(path):
        return False
    try:
        return len(os.listdir(path)) == 0
    except OSError:
        return False


def get_dir_status(path):
    """获取目录状态: 'not_exists', 'empty', 'not_empty'"""
    if not os.path.exists(path):
        return 'not_exists'
    if not os.path.isdir(path):
        return 'not_empty'
    if is_dir_empty(path):
        return 'empty'
    return 'not_empty'


def find_component_dir(search_dir, component_name, max_depth=2):
    """
    查找组件目录
    按照优先级：
    1. 精确匹配目录名（忽略大小写）
    2. 匹配以component开头且后面跟-或_或数字/点的目录
    3. 模糊匹配（以component名称部分匹配）
    """
    if not os.path.exists(search_dir):
        return None
    
    component_lower = component_name.lower()
    
    # 1. 精确匹配（忽略大小写）
    for root, dirs, files in os.walk(search_dir):
        depth = root[len(search_dir):].count(os.sep)
        if depth >= max_depth:
            dirs[:] = []  # 不继续深入
            continue
        
        for d in dirs:
            if d.lower() == component_lower:
                found_path = os.path.join(root, d)
                if os.path.isdir(found_path):
                    return found_path
    
    # 2. 匹配以component开头且后面跟-或_或数字/点的目录
    pattern1 = re.compile(r'^{0}[-_0-9.].*'.format(re.escape(component_name)), re.IGNORECASE)
    for root, dirs, files in os.walk(search_dir):
        depth = root[len(search_dir):].count(os.sep)
        if depth >= max_depth:
            dirs[:] = []
            continue
        
        for d in dirs:
            if pattern1.match(d):
                found_path = os.path.join(root, d)
                if os.path.isdir(found_path):
                    return found_path
    
    # 3. 模糊匹配
    for root, dirs, files in os.walk(search_dir):
        depth = root[len(search_dir):].count(os.sep)
        if depth >= max_depth:
            dirs[:] = []
            continue
        
        for d in dirs:
            if component_lower in d.lower():
                found_path = os.path.join(root, d)
                if os.path.isdir(found_path):
                    return found_path
    
    return None


def find_component_zip(search_dir, component_name, max_depth=2):
    """
    查找组件压缩包（.zip）
    优先级：
    1. 精确匹配 component_name + '.zip'（忽略大小写）
    2. 以 component_name 开头的 zip（component[-_0-9.]*.zip）
    3. 模糊匹配：包含 component_name 的 zip
    返回 zip 文件的绝对路径或 None
    """
    if not os.path.exists(search_dir):
        return None

    component_lower = component_name.lower()
    pattern1 = re.compile(r'^{0}[-_0-9.].*\.zip$'.format(re.escape(component_name)), re.IGNORECASE)

    # 遍历到指定深度
    for root, dirs, files in os.walk(search_dir):
        depth = root[len(search_dir):].count(os.sep)
        if depth >= max_depth:
            dirs[:] = []
            continue

        # 1. 精确匹配
        for f in files:
            if f.lower() == component_lower + '.zip':
                return os.path.join(root, f)

        # 2. 以 component 开头的 zip
        for f in files:
            if pattern1.match(f):
                return os.path.join(root, f)

        # 3. 模糊匹配
        for f in files:
            if f.lower().endswith('.zip') and component_lower in f.lower():
                return os.path.join(root, f)

    return None


def extract_zip_to_dir(zip_path, target_root_dir):
    """解压 zip 到 assets 根目录下并返回组件目录路径
    - 若 zip 内只有一个顶层目录，则返回该目录（解压到 target_root_dir）
    - 若 zip 内顶层为散列文件/多个目录，则创建以 zip 文件名命名的目录，并解压到该目录
    """
    if not os.path.exists(zip_path):
        raise RuntimeError('zip 文件不存在: {0}'.format(zip_path))
    if not os.path.isdir(target_root_dir):
        raise RuntimeError('目标根目录不存在或不是目录: {0}'.format(target_root_dir))

    with zipfile.ZipFile(zip_path, 'r') as zf:
        names = zf.namelist()
        # 提取顶层目录集合
        top_levels = set()
        for name in names:
            # 跳过空条目
            if not name:
                continue
            parts = name.split('/')
            if parts[0]:
                top_levels.add(parts[0])

        # 单一顶层目录，直接解压到根目录
        if len(top_levels) == 1:
            top_dir = list(top_levels)[0]
            zf.extractall(target_root_dir)
            comp_dir = os.path.join(target_root_dir, top_dir)
            return comp_dir
        # 多顶层或散列文件，解压到以文件名命名的目录
        else:
            base_name = os.path.splitext(os.path.basename(zip_path))[0]
            comp_dir = os.path.join(target_root_dir, base_name)
            if not os.path.exists(comp_dir):
                os.makedirs(comp_dir)
            zf.extractall(comp_dir)
            return comp_dir


def extract_tar_to_dir(tar_path, target_root_dir):
    """解压 tar 到目标根目录，并规范权限（去除 group/other 可写）。
    - 安全解压，防止目录穿越
    - 保留 TarInfo 的执行位，但移除组/其他写权（避免 777）
    """
    if not os.path.exists(tar_path):
        raise RuntimeError('tar 文件不存在: {0}'.format(tar_path))
    if not os.path.isdir(target_root_dir):
        raise RuntimeError('目标根目录不存在或不是目录: {0}'.format(target_root_dir))

    def _is_within_directory(directory, target):
        directory = os.path.abspath(directory)
        target = os.path.abspath(target)
        try:
            return os.path.commonprefix([target, directory]) == directory
        except Exception:
            return False

    with tarfile.open(tar_path, 'r:*') as tf:
        for member in tf.getmembers():
            # 跳过绝对路径与上级引用
            if member.name.startswith('/') or '..' in member.name.replace('\\', '/').split('/'):
                continue
            dest_path = os.path.join(target_root_dir, member.name)
            if not _is_within_directory(target_root_dir, dest_path):
                continue
            tf.extract(member, target_root_dir)
            try:
                # 仅规范普通文件和目录权限；链接不处理
                if member.isdir() or member.isfile():
                    desired = member.mode & 0o777
                    # 目录确保执行位存在
                    if member.isdir():
                        desired |= 0o111
                    # 移除 group/other 写权限，保留 owner 写权限
                    desired = (desired | 0o200) & (~0o022)
                    os.chmod(dest_path, desired)
            except Exception:
                pass


def get_timestamp():
    """获取时间戳字符串 YYYYMMDD_HHMM"""
    return time.strftime('%Y%m%d_%H%M')


def get_timestamp_short():
    """获取短时间戳字符串 YYYYMMDDHHMMSS"""
    return time.strftime('%Y%m%d%H%M%S')


def run_command(cmd, cwd=None, check=True):
    """执行shell命令"""
    try:
        result = subprocess.Popen(
            cmd,
            shell=True,
            stdout=subprocess.PIPE,
            stderr=subprocess.PIPE,
            cwd=cwd
        )
        stdout, stderr = result.communicate()

        # Python2/3 兼容：
        # - Python3 返回 str（解码）
        # - Python2 保持原始 bytes（满足测试对 str 类型的断言）
        if sys.version_info[0] >= 3:
            try:
                if isinstance(stdout, (bytes, bytearray)):
                    stdout = stdout.decode('utf-8', errors='ignore')
                if isinstance(stderr, (bytes, bytearray)):
                    stderr = stderr.decode('utf-8', errors='ignore')
            except Exception:
                pass

        if check and result.returncode != 0:
            raise RuntimeError("命令执行失败: {0}\n错误: {1}".format(cmd, stderr))

        return result.returncode, stdout, stderr
    except Exception as e:
        if check:
            raise
        return 1, "", str(e)


def replace_file_content(file_path, pattern, replacement, backup=True):
    """替换文件内容（使用正则表达式）"""
    if not os.path.exists(file_path):
        return False
    
    if backup:
        backup_path = file_path + '.bak'
        shutil.copy2(file_path, backup_path)
    
    try:
        with open(file_path, 'r') as f:
            content = f.read()
        
        new_content = re.sub(pattern, replacement, content)
        
        if new_content != content:
            with open(file_path, 'w') as f:
                f.write(new_content)
            return True
        return False
    except Exception as e:
        if backup and os.path.exists(backup_path):
            shutil.copy2(backup_path, file_path)
        raise


def get_current_user():
    """获取当前用户"""
    try:
        return os.getenv('USER') or os.getenv('USERNAME') or 'unknown'
    except:
        return 'unknown'


def check_root_user():
    """检查是否为root用户（跨平台安全）"""
    try:
        geteuid = getattr(os, 'geteuid', None)
        if callable(geteuid):
            return get_current_user() == 'root' or (geteuid() == 0)
        # Windows 或无 geteuid 情况：简单判断用户名
        return get_current_user().lower() == 'root'
    except Exception:
        return False


def _extract_user_from_path(path):
    """从路径中解析 home 下的用户名（/home/<user>/... 或 C:\\Users\\<user>\\...）。"""
    norm_path = os.path.abspath(path)
    parts = re.split(r'[\\/]+', norm_path)
    for idx, part in enumerate(parts):
        if part.lower() in ('home', 'users') and idx + 1 < len(parts):
            return parts[idx + 1]
    return None


def check_user_matches_path(base_path):
    """验证当前用户与脚本路径中的用户名是否一致。
    返回 (ok, expected_user, current_user)。若路径不含 home/Users 段，则视为无强制要求。
    """
    try:
        expected = _extract_user_from_path(base_path)
        current = getpass.getuser()
        if expected:
            return current == expected, expected, current
        return True, expected, current
    except Exception:
        # Fallback if getpass fails
        return True, None, get_current_user()


def get_script_dir():
    """获取脚本所在目录（返回scripts的父目录，即项目根目录）"""
    # 获取scripts目录的路径
    scripts_dir = os.path.dirname(os.path.abspath(__file__))
    # 返回父目录（项目根目录）
    return os.path.dirname(scripts_dir)


def get_parent_dir(path):
    """获取父目录路径"""
    return os.path.dirname(os.path.abspath(path))

