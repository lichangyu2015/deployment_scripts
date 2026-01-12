# -*- coding: utf-8 -*-
# nginx 部署与配置逻辑
from utils import print_info, print_warning, print_error, compat_open
import os
import stat
import sys
import re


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
            print_warning("未找到 sbin/nginx，可执行权限设置跳过")
    except Exception as e:
        print_warning("设置 sbin/nginx 执行权限时发生异常: {0}".format(e))

    # 2) 仅全量部署时调整脚本与 nginx.conf
    if deploy_mode != 'full':
        print_info("非全量部署，跳过 nginx.conf 中 /file/ root 替换")
        return

    # 2.1 更新 sbin/start.sh 与 sbin/stop.sh 中的路径为当前安装目录
    try:
        nginx_home = component_install_path
        nginx_home_norm = nginx_home.replace('\\', '/')
        start_sh = os.path.join(component_install_path, 'sbin', 'start.sh')
        stop_sh = os.path.join(component_install_path, 'sbin', 'stop.sh')

        if os.path.isfile(start_sh):
            try:
                base_dir = config.get_base_dir() if hasattr(config, 'get_base_dir') else None
                base_dir_norm = base_dir.replace('\\', '/') if base_dir else None

                # 如果脚本里已有 -p 路径，且该路径与 base_dir 相同，则仅打印日志不替换
                try:
                    with compat_open(start_sh, 'r', encoding='utf-8') as rf:
                        start_old = rf.read()
                except Exception:
                    start_old = ''

                old_p = None
                m = re.search(r"-p\s+(\S+)", start_old)
                if m:
                    old_p = m.group(1)

                if base_dir_norm and old_p and old_p.rstrip('/') == base_dir_norm.rstrip('/'):
                    print_info("start.sh 中 -p 已等于 base_dir，跳过替换: {0}".format(base_dir_norm))
                else:
                    start_cmd = "./nginx -c {0}/conf/nginx.conf -p {0}".format(nginx_home_norm)
                    print_info("准备更新 sbin/start.sh -> {0}".format(start_sh))
                    print_info("start.sh 写入命令: {0}".format(start_cmd))
                    with compat_open(start_sh, 'w', encoding='utf-8') as f:
                        f.write(start_cmd + "\n")
                    mode = os.stat(start_sh).st_mode
                    os.chmod(start_sh, mode | stat.S_IXUSR | stat.S_IXGRP | stat.S_IXOTH)
                    print_info("已更新 sbin/start.sh 并设置执行权限")
            except Exception as e:
                print_warning("更新 sbin/start.sh 失败: {0}".format(e))
        else:
            print_warning("未找到 sbin/start.sh，跳过路径更新")

        if os.path.isfile(stop_sh):
            try:
                base_dir = config.get_base_dir() if hasattr(config, 'get_base_dir') else None
                base_dir_norm = base_dir.replace('\\', '/') if base_dir else None

                try:
                    with compat_open(stop_sh, 'r', encoding='utf-8') as rf:
                        stop_old = rf.read()
                except Exception:
                    stop_old = ''

                old_p = None
                m = re.search(r"-p\s+(\S+)", stop_old)
                if m:
                    old_p = m.group(1)

                if base_dir_norm and old_p and old_p.rstrip('/') == base_dir_norm.rstrip('/'):
                    print_info("stop.sh 中 -p 已等于 base_dir，跳过替换: {0}".format(base_dir_norm))
                else:
                    stop_cmd = "./nginx -p {0} -s stop".format(nginx_home_norm)
                    print_info("准备更新 sbin/stop.sh -> {0}".format(stop_sh))
                    print_info("stop.sh 写入命令: {0}".format(stop_cmd))
                    with compat_open(stop_sh, 'w', encoding='utf-8') as f:
                        f.write(stop_cmd + "\n")
                    mode = os.stat(stop_sh).st_mode
                    os.chmod(stop_sh, mode | stat.S_IXUSR | stat.S_IXGRP | stat.S_IXOTH)
                    print_info("已更新 sbin/stop.sh 并设置执行权限")
            except Exception as e:
                print_warning("更新 sbin/stop.sh 失败: {0}".format(e))
        else:
            print_warning("未找到 sbin/stop.sh，跳过路径更新")
    except Exception as e:
        print_warning("更新启动/停止脚本时发生异常: {0}".format(e))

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
