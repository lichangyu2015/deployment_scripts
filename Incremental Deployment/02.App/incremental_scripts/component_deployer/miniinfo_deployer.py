# -*- coding: utf-8 -*-
# miniinfo 部署与配置逻辑
import os
import re
import logging
import sys

def update_miniinfo_config(config, component_install_path, backup_base_path=None):
    # 增量部署时只还原conf和bin/log，不做内容替换
    if backup_base_path:
        import shutil
        from utils import copy_tree
        backup_dir = os.path.join(backup_base_path, 'miniinfo')
        conf_path = os.path.join(component_install_path, 'conf')
        log_path = os.path.join(component_install_path, 'bin', 'log')
        backup_conf = os.path.join(backup_dir, 'conf')
        backup_log = os.path.join(backup_dir, 'bin', 'log')
        logging.info("[miniinfo] 增量部署，准备还原 conf 和 bin/log")
        if os.path.exists(backup_conf):
            try:
                shutil.rmtree(conf_path, ignore_errors=True)
                copy_tree(backup_conf, conf_path)
                logging.info("[miniinfo] conf 还原成功: {0}".format(conf_path))
            except Exception as e:
                logging.error("[miniinfo] conf 还原失败: {0}".format(e))
        else:
            logging.info("[miniinfo] 备份 conf 不存在，无需还原")
        if os.path.exists(backup_log):
            try:
                shutil.rmtree(log_path, ignore_errors=True)
                copy_tree(backup_log, log_path)
                logging.info("[miniinfo] bin/log 还原成功: {0}".format(log_path))
            except Exception as e:
                logging.error("[miniinfo] bin/log 还原失败: {0}".format(e))
        else:
            logging.info("[miniinfo] 备份 bin/log 不存在，无需还原")
        return

    # 全量部署时才替换数据库用户名和密码
    config_file = os.path.join(component_install_path, 'conf', 'mini_info.toml')
    logging.basicConfig(level=logging.INFO, format='[miniinfo] %(asctime)s %(levelname)s: %(message)s')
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
        bin_path = os.path.join(component_install_path, 'bin')
        found_sign = False
        found_mini_path = False
        found_pem = False
        for idx, line in enumerate(lines):
            line_strip = line.strip()
            if line_strip.startswith('db_url=') or line_strip.startswith('xone_db_url='):
                logging.info("第{0}行 原始: {1}".format(idx+1, line_strip))
                # 先替换用户名（:前的部分）
                line_user = re.sub(
                    r'([\w]+):password([%@])',
                    lambda m: user + ':password' + m.group(2),
                    line
                )
                if line != line_user:
                    logging.info("第{0}行 用户名替换后: {1}".format(idx+1, line_user.strip()))
                # 再替换密码（:和@或%之间的部分）
                line_new = re.sub(
                    r':password([%@])',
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
            elif line_strip.startswith('sign_url_prefix'):
                indent = line[:len(line) - len(line.lstrip())]
                fixed = '{0}sign_url_prefix = "{1}"\n'.format(indent, bin_path)
                new_lines.append(fixed)
                logging.info("第{0}行 设置 sign_url_prefix 为: {1}".format(idx+1, bin_path))
            elif line_strip.startswith('mini_server_path'):
                indent = line[:len(line) - len(line.lstrip())]
                fixed = '{0}mini_server_path = "{1}"\n'.format(indent, bin_path)
                new_lines.append(fixed)
                logging.info("第{0}行 设置 mini_server_path 为: {1}".format(idx+1, bin_path))
                found_mini_path = True
            elif line_strip.startswith('pem_path'):
                indent = line[:len(line) - len(line.lstrip())]
                pem_value = os.path.join(bin_path, 'public-key.pem')
                fixed = '{0}pem_path = "{1}"\n'.format(indent, pem_value)
                new_lines.append(fixed)
                logging.info("第{0}行 设置 pem_path 为: {1}".format(idx+1, pem_value))
                found_pem = True
            else:
                new_lines.append(line)
        if not found_sign:
            new_lines.append('sign_url_prefix = "{0}"\n'.format(bin_path))
        if not found_mini_path:
            new_lines.append('mini_server_path = "{0}"\n'.format(bin_path))
        if not found_pem:
            new_lines.append('pem_path = "{0}"\n'.format(os.path.join(bin_path, 'public-key.pem')))
        with compat_open(config_file, 'w', encoding='utf-8') as f:
            f.writelines(new_lines)
        logging.info("数据库用户名和密码替换完成: {0}".format(config_file))
    except Exception as e:
        logging.error("miniinfo 配置替换失败: {0}".format(e))
