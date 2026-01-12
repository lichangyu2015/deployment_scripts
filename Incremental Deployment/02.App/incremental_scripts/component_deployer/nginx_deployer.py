# -*- coding: utf-8 -*-
# nginx 部署与配置逻辑（增量：还原 conf 与证书，不改写 nginx.conf）
from utils import print_info, print_warning, copy_tree, compat_open
import os
import stat
import re


def update_nginx_config(config, component_install_path, backup_base_path=None):
    print_info("nginx 部署路径: {0}".format(component_install_path))

    # 确保 sbin/nginx 可执行（类 Unix）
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

    # 增量：同步更新 sbin/start.sh 与 sbin/stop.sh 的路径为当前安装目录；
    # 若脚本中已有 -p 路径与 base_dir 相同则仅打印日志，跳过重写。
    try:
        nginx_home = component_install_path
        nginx_home_norm = nginx_home.replace('\\', '/')
        base_dir = config.get_base_dir() if hasattr(config, 'get_base_dir') else None
        base_dir_norm = base_dir.replace('\\', '/') if base_dir else None

        start_sh = os.path.join(component_install_path, 'sbin', 'start.sh')
        stop_sh = os.path.join(component_install_path, 'sbin', 'stop.sh')

        if os.path.isfile(start_sh):
            try:
                try:
                    with compat_open(start_sh, 'r', encoding='utf-8') as rf:
                        start_old = rf.read()
                except Exception:
                    start_old = ''
                m = re.search(r"-p\s+(\S+)", start_old)
                old_p = m.group(1) if m else None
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
                try:
                    with compat_open(stop_sh, 'r', encoding='utf-8') as rf:
                        stop_old = rf.read()
                except Exception:
                    stop_old = ''
                m = re.search(r"-p\s+(\S+)", stop_old)
                old_p = m.group(1) if m else None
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

    # 增量：还原 nginx/conf/ 目录及证书 (*.key, *.crt)
    if backup_base_path:
        backup_dir = os.path.join(backup_base_path, 'nginx')
        backup_conf = os.path.join(backup_dir, 'conf')
        install_conf = os.path.join(component_install_path, 'conf')
        if os.path.exists(backup_conf):
            try:
                import shutil
                shutil.rmtree(install_conf, ignore_errors=True)
                if not os.path.exists(os.path.dirname(install_conf)):
                    os.makedirs(os.path.dirname(install_conf))
                copy_tree(backup_conf, install_conf)
                print_info("已还原 nginx/conf 及证书 (*.key, *.crt): {0}".format(install_conf))
            except Exception as e:
                print_warning("还原 nginx/conf 失败: {0}".format(e))
        else:
            print_warning("备份 nginx/conf 不存在，跳过还原")

    # 不改写 nginx.conf 内容（全量部署脚本负责改写）
    print_info("增量部署：不修改 nginx.conf 内容")
