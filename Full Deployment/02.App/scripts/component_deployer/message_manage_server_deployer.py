# -*- coding: utf-8 -*-
# message_manage_server 部署与配置逻辑
from utils import replace_file_content, print_info, print_warning, copy_tree
import os
import re
import logging
import sys

def update_message_manage_server_config(config, component_install_path, backup_base_path=None):
    """
    全量部署时替换配置（增量逻辑已移至增量流程）。
    """
    logging.basicConfig(level=logging.INFO, format='[message_manage_server] %(asctime)s %(levelname)s: %(message)s')

    # 全量部署时才替换用户名和密码
    config_file = os.path.join(component_install_path, 'message_server', 'conf', 'mainframe.toml')
    if not os.path.exists(config_file):
        logging.error("配置文件不存在: {0}".format(config_file))
        sys.exit(1)
    user = config.get('encrypt_db_user')
    password = config.get('encrypt_db_password')
    # 两者都缺失才早退；允许仅替换其中一个
    if not user and not password:
        logging.error("未提供 encrypt_db_user 与 encrypt_db_password，均为空")
        return
    try:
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
        for idx, line in enumerate(lines):
            line_strip = line.strip()
            if line_strip.startswith('db_url_username') and user:
                logging.info("第{0}行 原始: {1}".format(idx+1, line_strip))
                line_user = re.sub(
                    r'(db_url_username\s*=\s*")([^"]*)(")',
                    lambda m: m.group(1) + user + m.group(3),
                    line
                )
                if line != line_user:
                    logging.info("第{0}行 用户名替换后: {1}".format(idx+1, line_user.strip()))
                new_lines.append(line_user)
            elif line_strip.startswith('db_url_password') and password:
                logging.info("第{0}行 原始: {1}".format(idx+1, line_strip))
                line_pwd = re.sub(
                    r'(db_url_password\s*=\s*")([^"]*)(")',
                    lambda m: m.group(1) + password + m.group(3),
                    line
                )
                if line != line_pwd:
                    logging.info("第{0}行 密码替换后: {1}".format(idx+1, line_pwd.strip()))
                new_lines.append(line_pwd)
            else:
                new_lines.append(line)
        with compat_open(config_file, 'w', encoding='utf-8') as f:
            f.writelines(new_lines)
        logging.info("数据库用户名和密码替换完成: {0}".format(config_file))
    except Exception as e:
        logging.error("message_manage_server 配置替换失败: {0}".format(e))
    if password:
        pattern = r'^(db_url_password\s*=\s*")([^"]*)(".*)$'
        replacement = r'\g<1>{0}\g<3>'.format(password)
        replace_file_content(config_file, pattern, replacement)
