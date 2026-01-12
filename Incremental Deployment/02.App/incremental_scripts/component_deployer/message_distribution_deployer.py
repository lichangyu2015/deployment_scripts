# -*- coding: utf-8 -*-
# message_distribution 增量部署：还原 server_message_distribution 的关键目录
import os
import logging

from utils import copy_tree


def update_message_distribution_config(config, component_install_path, backup_base_path=None):
    """增量：还原 server_message_distribution/conf、server_message_distribution/log、server_message_distribution/bin/_log。
    全量：不做额外改写（主流程已复制新版本）。
    """
    logging.basicConfig(level=logging.INFO, format='[message_distribution] %(asctime)s %(levelname)s: %(message)s')

    if not backup_base_path:
        logging.info("增量备份目录未提供，跳过还原")
        return

    backup_dir = os.path.join(backup_base_path, 'message_distribution')
    targets = [
        (os.path.join(backup_dir, 'server_message_distribution', 'conf'),
         os.path.join(component_install_path, 'server_message_distribution', 'conf'),
         'conf'),
        (os.path.join(backup_dir, 'server_message_distribution', 'log'),
         os.path.join(component_install_path, 'server_message_distribution', 'log'),
         'log'),
        (os.path.join(backup_dir, 'server_message_distribution', 'bin', '_log'),
         os.path.join(component_install_path, 'server_message_distribution', 'bin', '_log'),
         'bin/_log'),
    ]

    for src, dst, label in targets:
        if os.path.exists(src):
            try:
                import shutil
                shutil.rmtree(dst, ignore_errors=True)
                # 确保父目录存在
                parent = os.path.dirname(dst)
                if not os.path.exists(parent):
                    os.makedirs(parent)
                copy_tree(src, dst)
                logging.info("[{0}] 还原成功: {1}".format(label, dst))
            except Exception as e:
                logging.error("[{0}] 还原失败: {1}".format(label, e))
        else:
            logging.info("备份 [{0}] 不存在，跳过".format(label))
