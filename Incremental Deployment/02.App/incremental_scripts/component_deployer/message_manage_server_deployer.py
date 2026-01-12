# -*- coding: utf-8 -*-
# message_manage_server 部署与配置逻辑
from utils import replace_file_content, print_info, print_warning, copy_tree
import os
import re
import logging
import sys

def update_message_manage_server_config(config, component_install_path, backup_base_path=None):
    """
    增量部署时只还原 conf 和 bin/log，不做用户名和密码替换。全量部署时才做替换。
    """
    logging.basicConfig(level=logging.INFO, format='[message_manage_server] %(asctime)s %(levelname)s: %(message)s')
    if backup_base_path:
        backup_dir = os.path.join(backup_base_path, 'message_manage_server')
        conf_path = os.path.join(component_install_path, 'message_server', 'conf')
        log_path = os.path.join(component_install_path, 'message_server', 'log')
        backup_conf = os.path.join(backup_dir, 'message_server', 'conf')
        backup_log = os.path.join(backup_dir, 'message_server', 'log')
        logging.info("[message_manage_server] 增量部署，准备还原 conf 和 log")
        logging.info("[message_manage_server] 开始还原 conf 和 log")
        # conf 目录还原
        if os.path.exists(backup_conf):
            try:
                import shutil
                shutil.rmtree(conf_path, ignore_errors=True)
                copy_tree(backup_conf, conf_path)
                logging.info("[message_manage_server] conf 还原成功: {0}".format(conf_path))
            except Exception as e:
                logging.error("[message_manage_server] conf 还原失败: {0}".format(e))
        else:
            logging.info("[message_manage_server] 备份 conf 不存在，无需还原")
        # log 目录还原
        if os.path.exists(backup_log):
            try:
                import shutil
                shutil.rmtree(log_path, ignore_errors=True)
                copy_tree(backup_log, log_path)
                logging.info("[message_manage_server] log 还原成功: {0}".format(log_path))
            except Exception as e:
                logging.error("[message_manage_server] log 还原失败: {0}".format(e))
        else:
            logging.info("[message_manage_server] 备份 log 不存在，无需还原")
        return

    # 全量部署时才替换用户名和密码
    config_file = os.path.join(component_install_path, 'message_server', 'conf', 'mainframe.toml')
    if not os.path.exists(config_file):
        logging.error("配置文件不存在: {0}".format(config_file))
        sys.exit(1)
    user = config.get('encrypt_db_user')
    password = config.get('encrypt_db_password')
    if not user or not password:
        logging.error("未提供 encrypt_db_user 或 encrypt_db_password，user={0}, password={1}".format(user, password))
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
            if line_strip.startswith('db_url_username'):
                logging.info("第{0}行 原始: {1}".format(idx+1, line_strip))
                line_user = re.sub(
                    r'(db_url_username\s*=\s*")([^"]*)(")',
                    lambda m: m.group(1) + user + m.group(3),
                    line
                )
                if line != line_user:
                    logging.info("第{0}行 用户名替换后: {1}".format(idx+1, line_user.strip()))
                new_lines.append(line_user)
            elif line_strip.startswith('db_url_password'):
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
