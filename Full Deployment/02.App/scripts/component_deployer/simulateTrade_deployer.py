# -*- coding: utf-8 -*-
# simulateTrade 部署与配置逻辑
from utils import print_info, print_warning
import os

def update_simulateTrade_config(config, component_install_path):
    """simulateTrade 组件如需配置替换可在此实现"""
    # 目前未涉及数据库配置，如有需要可补充
    print_info("simulateTrade 部署路径: {0}".format(component_install_path))
