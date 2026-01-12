# -*- coding: utf-8 -*-
# nginx 部署与配置逻辑
from utils import print_info, print_warning, print_error, compat_open
import os
import stat
import sys


def update_nginx_config(config, component_install_path, deploy_mode=None):
    """nginx 部署后调整执行权限，并在全量部署时修正 /file/ 的 root 路径"""
    print_info("nginx 部署路径: {0}".format(component_install_path))

    # 1) 确保 sbin/nginx 可执行
    nginx_bin = os.path.join(component_install_path, 'sbin', 'nginx')
    try:
        if os.path.isfile(nginx_bin):
            mode = os.stat(nginx_bin).st_mode
            if not (mode & stat.S_IXUSR):
                os.chmod(nginx_bin, mode | stat.S_IXUSR | stat.S_IXGRP | stat.S_IXOTH)
                print_info("已为 sbin/nginx 设置执行权限")
            else:
                print_info("sbin/nginx 已具备执行权限，跳过变更")
        else:
            print_error("未找到 sbin/nginx，退出")
            sys.exit(1)
    except Exception as e:
        print_warning("设置 sbin/nginx 执行权限时发生异常: {0}".format(e))

    # 2) 仅全量部署时调整 nginx.conf 中 location /file/ 的 root
    if deploy_mode != 'full':
        print_info("非全量部署，跳过 nginx.conf 中 /file/ root 替换")
        return

    # 2.1) 全量部署时，替换 sbin/start.sh 与 sbin/stop.sh 中的 base_dir 前缀
    try:
        base_dir_path = config.get_base_dir()
        if base_dir_path:
            base_dir_slash = base_dir_path if base_dir_path.endswith('/') else base_dir_path + '/'
            old_prefix = '/home/dfitc/xone-mtp/server_mini/'
            if old_prefix == base_dir_slash:
                print_info("old_prefix 与 base_dir 相同，无需替换 start/stop.sh")
            else:
                for fname in ('start.sh', 'stop.sh'):
                    fpath = os.path.join(component_install_path, 'sbin', fname)
                    try:
                        if os.path.isfile(fpath):
                            with compat_open(fpath, 'r', encoding='utf-8') as f:
                                content = f.read()
                            new_content = content.replace(old_prefix, base_dir_slash)
                            if new_content != content:
                                with compat_open(fpath, 'w', encoding='utf-8') as f:
                                    f.write(new_content)
                                print_info("已更新 {0} 中的路径前缀为 base_dir".format(fpath))
                            else:
                                print_error("未在 {0} 中找到需替换的路径前缀".format(fpath))
                                sys.exit(1)
                        else:
                            print_warning("未找到脚本文件: {0}".format(fpath))
                    except Exception as e:
                        print_warning("更新 {0} 失败: {1}".format(fpath, e))
        else:
            print_warning("未获取到 base_dir，跳过 start/stop.sh 路径替换")
    except Exception as e:
        print_warning("处理 start/stop.sh 路径替换时发生异常: {0}".format(e))

    miniinfo_install = config.get_component_install_path('miniinfo')
    if not miniinfo_install:
        print_warning("未获取到 miniinfo 安装路径，跳过 nginx.conf 修改")
        return
    target_root = os.path.join(miniinfo_install, 'bin')

    nginx_conf = os.path.join(component_install_path, 'conf', 'nginx.conf')
    if not os.path.isfile(nginx_conf):
        print_error("全量部署需要修改 nginx.conf，但未找到文件: {0}".format(nginx_conf))
        sys.exit(1)

    try:
        with compat_open(nginx_conf, 'r', encoding='utf-8') as f:
            lines = f.readlines()
    except Exception as e:
        print_warning("读取 nginx.conf 失败: {0}".format(e))
        return

    replaced_file_root = 0
    replaced_well_known_root = 0
    replaced_minitrade_alias = 0

    base_dir_path = config.get_base_dir()
    simulate_trade_path = config.get_component_install_path('simulateTrade')
    if simulate_trade_path and not simulate_trade_path.endswith('/'):
        simulate_trade_path = simulate_trade_path + '/'

    block = None  # None | 'file' | 'wellknown' | 'minitrade'
    for idx, line in enumerate(lines):
        lstrip = line.strip()
        if 'location' in line:
            if '/file/' in line:
                block = 'file'
            elif '.well-known/pki-validation/' in line:
                block = 'wellknown'
            elif ' /minitrade' in line or '/minitrade ' in line:
                block = 'minitrade'

        if block == 'file' and lstrip.startswith('root'):
            indent = line[:len(line) - len(line.lstrip())]
            lines[idx] = "{0}root  {1};\n".format(indent, target_root)
            replaced_file_root += 1
        elif block == 'wellknown' and lstrip.startswith('root') and base_dir_path:
            indent = line[:len(line) - len(line.lstrip())]
            lines[idx] = "{0}root  {1};\n".format(indent, base_dir_path)
            replaced_well_known_root += 1
        elif block == 'minitrade' and lstrip.startswith('alias') and simulate_trade_path:
            indent = line[:len(line) - len(line.lstrip())]
            lines[idx] = "{0}alias {1};\n".format(indent, simulate_trade_path)
            replaced_minitrade_alias += 1

        if block and '}' in line:
            block = None

    try:
        with compat_open(nginx_conf, 'w', encoding='utf-8') as f:
            f.writelines(lines)
        if replaced_file_root:
            print_info("已更新 nginx.conf 中 {0} 处 location /file/ 的 root 为 {1}".format(replaced_file_root, target_root))
        else:
            print_error("未在 nginx.conf 中找到 location /file/ 的 root 行")
            sys.exit(1)
        # 需要至少两处 /file/ 的 root，少于2处则强制退出
        if replaced_file_root < 2:
            print_error("location /file/ 的 root 少于2处，实际: {0}".format(replaced_file_root))
            sys.exit(1)
        if replaced_well_known_root:
            print_info("已将 .well-known/pki-validation/ 的 root 设为 {0}".format(base_dir_path))
        else:
            print_error("未找到 .well-known/pki-validation/ 的 root 行")
            sys.exit(1)
        if replaced_minitrade_alias:
            print_info("已将 /minitrade 的 alias 设为 {0}".format(simulate_trade_path))
        else:
            print_error("未找到 /minitrade 的 alias 行")
            sys.exit(1)
    except Exception as e:
        print_warning("写入 nginx.conf 失败: {0}".format(e))
