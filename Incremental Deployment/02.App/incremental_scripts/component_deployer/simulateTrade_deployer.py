# -*- coding: utf-8 -*-
# simulateTrade 增量部署：仅复制静态资源与页面
from utils import print_info


def update_simulateTrade_config(config, component_install_path, backup_base_path=None):
    # 主流程已完成清空并从 assets 复制，这里不再二次清空/回滚
    print_info("simulateTrade 增量后处理：无需额外操作")
