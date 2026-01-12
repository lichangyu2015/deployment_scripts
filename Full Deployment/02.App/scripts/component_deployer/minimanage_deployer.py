# -*- coding: utf-8 -*-
# minimanage 部署与配置逻辑
import os
import re
import logging
import sys

def update_minimanage_config(config, component_install_path, backup_base_path=None):
    # 全量部署时替换数据库用户名和密码
    config_file = os.path.join(component_install_path, 'conf', 'mini_server.toml')
    logging.basicConfig(level=logging.INFO, format='[minimanage] %(asctime)s %(levelname)s: %(message)s')
    if not os.path.exists(config_file):
        logging.error("配置文件不存在: {0}".format(config_file))
        sys.exit(1)
    password = config.get('db_password')
    user = config.get('db_user')
    if not user or not password:
        logging.error("未提供 db_user 或 db_password，user={0}, password={1}".format(user, password))
        return
    try:
        # Python2/3兼容 open（支持 encoding）
        try:
            import io
        except ImportError:
            io = None
        def compat_open(filename, mode='r', encoding=None):
            if io is not None and encoding is not None:
                return io.open(filename, mode, encoding=encoding)
            return open(filename, mode)

        with compat_open(config_file, 'r', encoding='utf-8') as f:
            lines = f.readlines()

        new_lines = []
        miniinfo_path = config.get_component_install_path('miniinfo')
        miniinfo_bin = os.path.join(miniinfo_path, 'bin') if miniinfo_path else None
        base_dir = config.get_base_dir()
        db_backup_dir = os.path.join(os.path.dirname(base_dir), 'db_backup') if base_dir else None
        found_dir = False
        found_upload = False
        found_mini_path = False

        for idx, line in enumerate(lines):
            line_strip = line.strip()
            if line_strip.startswith('db_url='):
                logging.info("第{0}行 原始: {1}".format(idx+1, line_strip))
                # 先替换用户名
                line_user = re.sub(
                    r'([\w]+):password([@%])',
                    lambda m: user + ':password' + m.group(2),
                    line
                )
                if line != line_user:
                    logging.info("第{0}行 用户名替换后: {1}".format(idx+1, line_user.strip()))
                # 再替换密码
                line_new = re.sub(
                    r':password([@%])',
                    lambda m: ':' + password + m.group(1),
                    line_user
                )
                if line_user != line_new:
                    logging.info("第{0}行 密码替换后: {1}".format(idx+1, line_new.strip()))
                if line != line_new:
                    logging.info("第{0}行 最终替换后: {1}".format(idx+1, line_new.strip()))
                else:
                    logging.warning("第{0}行 未发生替换: {1}".format(idx+1, line_strip))
                new_lines.append(line_new)
            elif line_strip.startswith('dir') and db_backup_dir:
                indent = line[:len(line) - len(line.lstrip())]
                fixed = '{0}dir = "{1}"\n'.format(indent, db_backup_dir)
                new_lines.append(fixed)
                logging.info("第{0}行 设置 dir 为: {1}".format(idx+1, db_backup_dir))
                found_dir = True
            elif line_strip.startswith('upload_dir') and miniinfo_bin:
                indent = line[:len(line) - len(line.lstrip())]
                fixed = '{0}upload_dir = "{1}"\n'.format(indent, miniinfo_bin)
                new_lines.append(fixed)
                logging.info("第{0}行 设置 upload_dir 为: {1}".format(idx+1, miniinfo_bin))
                found_upload = True
            elif line_strip.startswith('mini_server_path') and miniinfo_bin:
                indent = line[:len(line) - len(line.lstrip())]
                fixed = '{0}mini_server_path = "{1}"\n'.format(indent, miniinfo_bin)
                new_lines.append(fixed)
                logging.info("第{0}行 设置 mini_server_path 为: {1}".format(idx+1, miniinfo_bin))
                found_mini_path = True
            else:
                new_lines.append(line)

        # 若未出现相关键，且我们能计算出值，则在末尾追加，保证存在
        if db_backup_dir and not found_dir:
            new_lines.append('dir = "{0}"\n'.format(db_backup_dir))
        if miniinfo_bin and not found_upload:
            new_lines.append('upload_dir = "{0}"\n'.format(miniinfo_bin))
        if miniinfo_bin and not found_mini_path:
            new_lines.append('mini_server_path = "{0}"\n'.format(miniinfo_bin))

        with compat_open(config_file, 'w', encoding='utf-8') as f:
            f.writelines(new_lines)
        logging.info("数据库用户名和密码替换完成，并更新 dir/upload_dir/mini_server_path: {0}".format(config_file))
    except Exception as e:
        logging.error("minimanage 配置替换失败: {0}".format(e))
