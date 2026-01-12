#!/usr/bin/env python
# -*- coding: utf-8 -*-
"""
配置文件解析模块（增量部署专用）
解析 incremental_hosts.ini 配置文件
完全使用Python路径处理，不使用任何Ansible模板语法
兼容Python2和Python3
"""

import os
import sys

try:
    import configparser
except ImportError:
    import ConfigParser as configparser

from utils import get_script_dir, get_timestamp


class ConfigParser:
    """配置文件解析器（增量）"""
    
    def __init__(self, config_file='incremental_hosts.ini'):
        """初始化配置解析器"""
        # 如果配置文件路径不是绝对路径，尝试相对于项目根目录
        if not os.path.isabs(config_file):
            script_dir = get_script_dir()
            potential_path = os.path.join(script_dir, config_file)
            if os.path.exists(potential_path):
                self.config_file = potential_path
            else:
                self.config_file = config_file
        else:
            self.config_file = config_file
        
        self.config = None
        self.vars = {}
        self.project_root = get_script_dir()
        self._load_config()
    
    def _load_config(self):
        """加载配置文件"""
        if not os.path.exists(self.config_file):
            raise IOError("配置文件不存在: {0}".format(self.config_file))
        
        # 创建配置解析器
        if sys.version_info[0] < 3:
            self.config = configparser.RawConfigParser()
        else:
            self.config = configparser.RawConfigParser()
        
        # 读取配置文件（强制按 UTF-8/UTF-8-SIG 处理，避免 Windows 默认编码导致解析失败）
        try:
            import io
            with io.open(self.config_file, 'r', encoding='utf-8-sig') as f:
                self.config.read_file(f)
        except Exception:
            # 回退到默认行为（兼容极端环境）
            self.config.read(self.config_file)
        
        # 解析所有变量
        self._parse_vars()
    
    def _parse_vars(self):
        """解析所有变量，使用纯Python路径处理"""
        # 读取[all:vars]节
        if self.config.has_section('all:vars'):
            for key, value in self.config.items('all:vars'):
                # 直接存储原始值，路径处理在get_path时进行
                self.vars[key] = value
    
    def _resolve_path(self, path_value, relative_to_base_dir=False):
        """
        解析路径值
        - 如果是相对路径：
          - 如果relative_to_base_dir=True，相对于base_dir
          - 否则相对于项目根目录
        - 如果是绝对路径，直接使用
        - 支持~用户目录展开
        """
        if not path_value:
            return None
        
        # 展开用户目录
        if path_value.startswith('~'):
            path_value = os.path.expanduser(path_value)
        
        # 如果是绝对路径，直接返回
        if os.path.isabs(path_value):
            return os.path.normpath(path_value)
        
        # 相对路径处理
        if relative_to_base_dir:
            base_dir = self.get_path('base_dir')
            if base_dir:
                return os.path.normpath(os.path.join(base_dir, path_value))
        
        # 相对于项目根目录
        return os.path.normpath(os.path.join(self.project_root, path_value))
    
    def get(self, key, default=None):
        """获取配置值"""
        if key in self.vars:
            return self.vars[key]
        # 兼容ConfigParser默认将key转小写的行为
        key_lower = key.lower()
        return self.vars.get(key_lower, default)
    
    def get_bool(self, key, default=False):
        """获取布尔值配置"""
        value = self.get(key, default)
        if isinstance(value, bool):
            return value
        if isinstance(value, str):
            return value.lower() in ('true', 'yes', '1', 'on')
        return bool(value)
    
    def get_path(self, key, default=None):
        """获取路径配置，自动解析相对/绝对路径"""
        value = self.get(key, default)
        if value:
            return self._resolve_path(value)
        return None
    
    def get_component_enable(self, component_name):
        """获取组件是否启用"""
        key = 'enable_{0}'.format(component_name)
        return self.get_bool(key, False)
    
    def get_component_install_path(self, component_name):
        """获取组件安装路径"""
        key = '{0}_install_path'.format(component_name)
        path_value = self.get(key)
        if path_value:
            # 组件路径如果是相对路径，相对于base_dir
            return self._resolve_path(path_value, relative_to_base_dir=True)
        
        # 如果没有配置，使用base_dir + component_name
        base_dir = self.get_path('base_dir')
        if base_dir:
            return os.path.join(base_dir, component_name)
        return None
    
    def get_component_original_path(self, component_name):
        """获取组件原始路径（备份源路径）"""
        key = '{0}_original_path'.format(component_name)
        path_value = self.get(key)
        if path_value:
            # 组件路径如果是相对路径，相对于base_dir
            return self._resolve_path(path_value, relative_to_base_dir=True)
        # 如果没有配置，使用install_path
        return self.get_component_install_path(component_name)
    
    def get_all_components(self):
        """获取所有组件列表"""
        components = [
            'message_manage_server',
            'miniinfo',
            'minimanage',
            'message_distribution',
            'control_script',
            'collection',
            'nginx',
            'simulateTrade'
        ]
        return components
    
    def get_enabled_components(self):
        """获取启用的组件列表"""
        enabled = []
        for component in self.get_all_components():
            if self.get_component_enable(component):
                enabled.append(component)
        return enabled
    
    def get_source_file(self):
        """获取源文件路径"""
        source_file = self.get_path('source_file')
        if source_file:
            return source_file
        # 默认路径：项目根目录下的assets目录
        return os.path.join(self.project_root, 'assets')
    
    def get_base_dir(self):
        """获取基础安装目录"""
        return self.get_path('base_dir')
    
    def get_backup_base_path(self, timestamp=None):
        """获取备份基础路径，所有备份都放到和 log 同级的 back_up 目录下，每次新建 back_up_时间戳 子文件夹"""
        if timestamp is None:
            timestamp = get_timestamp()
        # back_up 目录与 log 同级
        parent_dir = os.path.dirname(get_script_dir()) if os.path.basename(get_script_dir()) == 'scripts' else get_script_dir()
        backup_root = os.path.join(parent_dir, 'back_up')
        if not os.path.exists(backup_root):
            os.makedirs(backup_root)
        backup_path = os.path.join(backup_root, 'back_up_{0}'.format(timestamp))
        return backup_path
    
    def get_db_config(self, component_name):
        """获取数据库配置"""
        config = {}
        
        # message_manage_server使用加密的用户名密码
        if component_name == 'message_manage_server':
            config['user'] = self.get('encrypt_db_user')
            config['password'] = self.get('encrypt_db_password')
        else:
            config['user'] = self.get('db_user')
            config['password'] = self.get('db_password')
        
        return config
