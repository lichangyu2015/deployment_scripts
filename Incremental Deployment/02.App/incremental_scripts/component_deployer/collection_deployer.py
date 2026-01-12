# -*- coding: utf-8 -*-
# collection 部署与配置逻辑（增量专用，同步全量逻辑但仅在全量时替换）
import os
import re
import logging
import sys


def update_collection_config(config, component_install_path, backup_base_path=None):
    """
    全量部署时替换 collection.toml；增量部署仅还原 conf，不做替换。
    """
    # 增量部署：仅还原 conf
    if backup_base_path:
        import shutil
        from utils import copy_tree
        backup_dir = os.path.join(backup_base_path, 'collection')
        conf_path = os.path.join(component_install_path, 'conf')
        backup_conf = os.path.join(backup_dir, 'conf')
        logging.info("[collection] 增量部署，准备还原 conf")
        if os.path.exists(backup_conf):
            try:
                shutil.rmtree(conf_path, ignore_errors=True)
                copy_tree(backup_conf, conf_path)
                logging.info("[collection] conf 还原成功: {0}".format(conf_path))
            except Exception as e:
                logging.error("[collection] conf 还原失败: {0}".format(e))
        else:
            logging.info("[collection] 备份 conf 不存在，无需还原")
        return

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
                logging.info("第{0}行 原始: {1}".format(idx + 1, line_strip))
                # 先替换用户名
                line_user = re.sub(
                    r'(DbUrl[ \t]*=[ \t]*\")([^:]*)(:.*$)',
                    lambda m: m.group(1) + user + m.group(3),
                    line
                )
                if line != line_user:
                    logging.info("第{0}行 用户名替换后: {1}".format(idx + 1, line_user.strip()))
                # 再替换密码（使用 lambda 避免反向引用歧义）
                line_new = re.sub(r':[^":@]*([@%])', lambda m: ':' + password + m.group(1), line_user)
                if line_user != line_new:
                    logging.info("第{0}行 密码替换后: {1}".format(idx + 1, line_new.strip()))
                if line != line_new:
                    logging.info("第{0}行 最终替换后: {1}".format(idx + 1, line_new.strip()))
                else:
                    logging.warning("第{0}行 未发生替换: {1}".format(idx + 1, line_strip))
                new_lines.append(line_new)
            else:
                new_lines.append(line)
        with compat_open(config_file, 'w', encoding='utf-8') as f:
            f.writelines(new_lines)
        logging.info("数据库用户名和密码替换完成: {0}".format(config_file))
    except Exception as e:
        logging.error("collection 配置替换失败: {0}".format(e))
