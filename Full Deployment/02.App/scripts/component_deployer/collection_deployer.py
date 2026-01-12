# -*- coding: utf-8 -*-
# collection 部署与配置逻辑
import os
import re
import logging
import sys

def update_collection_config(config, component_install_path, backup_base_path=None):
    """
    全量部署时替换 collection.toml。
    """
    config_file = os.path.join(component_install_path, 'conf', 'collection.toml')
    logging.basicConfig(level=logging.INFO, format='[collection] %(asctime)s %(levelname)s: %(message)s')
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
        for idx, line in enumerate(lines):
            line_strip = line.strip()
            if line_strip.startswith('DbUrl'):
                logging.info("第{0}行 原始: {1}".format(idx+1, line_strip))
                # 替换用户名与密码（: 和 @/% 之间的内容）
                line_new = re.sub(
                    r'([^":\s]+):([^@%\"]+)([@%])',
                    lambda m: user + ':' + password + m.group(3),
                    line
                )
                if line != line_new:
                    logging.info("第{0}行 最终替换后: {1}".format(idx+1, line_new.strip()))
                else:
                    logging.warning("第{0}行 未发生替换: {1}".format(idx+1, line_strip))
                new_lines.append(line_new)
            else:
                new_lines.append(line)
        with compat_open(config_file, 'w', encoding='utf-8') as f:
            f.writelines(new_lines)
        logging.info("数据库用户名和密码替换完成: {0}".format(config_file))
    except Exception as e:
        logging.error("collection 配置替换失败: {0}".format(e))
