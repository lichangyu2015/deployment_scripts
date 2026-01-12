#!/usr/bin/env python
# -*- coding: utf-8 -*-
"""
增量部署入口脚本
- 固定增量部署（无交互）
- 使用 incremental_hosts.ini 配置
- 完全使用 incremental_scripts 下的独立模块（不与 scripts 共享代码）
"""

import os
import sys
import argparse

# 确保优先使用当前 incremental_scripts 目录下的模块（不引入 scripts）
CURRENT_DIR = os.path.dirname(os.path.abspath(__file__))
if CURRENT_DIR not in sys.path:
    sys.path.insert(0, CURRENT_DIR)

from utils import (
    print_info, print_success, print_warning, print_error,
    get_system_arch, get_system_os, get_timestamp, get_timestamp_short,
    ensure_dir, get_dir_status, find_component_dir, check_root_user,
    get_script_dir, Colors, copy_tree, remove_dir, find_component_zip,
    extract_zip_to_dir, extract_tar_to_dir
)
from config_parser import ConfigParser
import importlib

# Python2/3 兼容：输入函数别名
try:
    input = raw_input  # noqa: F821
except NameError:
    pass


class UpdateDeploymentApp:
    """增量部署主类（固定 increment 模式）"""

    def __init__(self, config_file='incremental_hosts.ini'):
        # 配置文件绝对化（以项目根目录为基准，即 scripts 的父目录）
        if not os.path.isabs(config_file):
            script_dir = get_script_dir()
            self.config_file = os.path.join(script_dir, config_file)
        else:
            self.config_file = config_file

        self.deploy_mode = 'increment'
        self.config = None
        self.log_file = None
        self.backup_base_path = None

        self._load_config()
        self._init_log()

    def _load_config(self):
        print_info("加载配置文件: {0}".format(self.config_file))
        try:
            self.config = ConfigParser(self.config_file)
            print_success("配置文件加载成功")
        except Exception as e:
            print_error("配置文件加载失败: {0}".format(str(e)))
            sys.exit(1)

        base_dir = self.config.get_base_dir()
        if not base_dir:
            print_error("关键配置 base_dir 未定义")
            sys.exit(1)

        source_file = self.config.get_source_file()
        print_info("源文件路径: {0}".format(source_file))
        if not source_file:
            print_error("源文件路径未配置")
            sys.exit(1)
        source_file = source_file.rstrip('/').rstrip('\\')
        if not os.path.exists(source_file):
            print_error("源文件路径不存在: {0}".format(source_file))
            print_info("当前工作目录: {0}".format(os.getcwd()))
            print_info("项目根目录: {0}".format(get_script_dir()))
            sys.exit(1)
        self.config.vars['source_file'] = source_file

    def _init_log(self):
        log_dir = os.path.join(get_script_dir(), 'log')
        ensure_dir(log_dir)
        timestamp = get_timestamp_short()
        log_filename = 'deploy_app_{0}.log'.format(timestamp)
        self.log_file = os.path.join(log_dir, log_filename)
        print_info("日志文件: {0}".format(self.log_file))
        try:
            with open(self.log_file, 'a') as f:
                pass
        except Exception:
            pass

    def _count_entries(self, path):
        files = 0
        dirs = 0
        for _, dirnames, filenames in os.walk(path):
            dirs += len(dirnames)
            files += len(filenames)
        return files, dirs

    def _log(self, message):
        if self.log_file:
            try:
                with open(self.log_file, 'a') as f:
                    f.write(message + '\n')
            except Exception:
                pass

    def _find_components(self):
        source_file = self.config.get_source_file()
        enabled_components = self.config.get_enabled_components()

        print_info("查找组件目录...")
        print_info("源文件目录: {0}".format(source_file))
        print_info("启用的组件: {0}".format(', '.join(enabled_components)))

        component_paths = {}
        app_dir = os.path.join(source_file, 'app')
        app_tar = os.path.join(source_file, 'app.tar')

        component_mapping = {
            'message_manage_server': 'message_manage_server',
            'miniinfo': 'miniinfo',
            'minimanage': 'minimanage',
            'message_distribution': 'message_distribution',
            'control_script': 'control_script',
            'collection': 'collection',
            'nginx': 'nginx',
            'simulateTrade': 'simulateTrade',
        }

        for component_name in enabled_components:
            search_name = component_mapping.get(component_name, component_name)
            found_path = find_component_dir(source_file, search_name, max_depth=2)
            if found_path:
                component_paths[component_name] = found_path
                print_success("找到组件 {0}: {1}".format(component_name, found_path))
                continue

            # 压缩包查找/解压：assets 根、app.tar、app 内
            zip_path = find_component_zip(source_file, search_name, max_depth=2)
            if zip_path:
                print_info("未找到目录，在 assets 中发现压缩包 {0}，开始解压".format(zip_path))
                extracted_dir = extract_zip_to_dir(zip_path, source_file)
                found_path = find_component_dir(source_file, search_name, max_depth=2) or extracted_dir
                component_paths[component_name] = found_path
                print_success("找到组件 {0}: {1}".format(component_name, found_path))
                continue

            if os.path.exists(app_tar) and not os.path.isdir(app_dir):
                print_info("未找到目录，尝试解压 app.tar 以获取组件包")
                try:
                    if not os.path.isdir(app_dir):
                        os.makedirs(app_dir)
                except Exception:
                    pass
                extract_tar_to_dir(app_tar, app_dir)

            zip_path = find_component_zip(source_file, search_name, max_depth=2)
            if zip_path:
                print_info("解压 app.tar 后在 assets 中发现压缩包 {0}，开始解压".format(zip_path))
                extracted_dir = extract_zip_to_dir(zip_path, source_file)
                found_path = find_component_dir(source_file, search_name, max_depth=2) or extracted_dir
                component_paths[component_name] = found_path
                print_success("找到组件 {0}: {1}".format(component_name, found_path))
                continue

            if os.path.isdir(app_dir):
                # 先直接查找 app 内目录
                dir_in_app = find_component_dir(app_dir, search_name, max_depth=2)
                if dir_in_app:
                    component_paths[component_name] = dir_in_app
                    print_success("在 app 目录中找到组件 {0}: {1}".format(component_name, dir_in_app))
                    continue
                # 再查找 app 内 zip
                zip_path = find_component_zip(app_dir, search_name, max_depth=2)
                if zip_path:
                    print_info("未找到目录，在 app 内发现压缩包 {0}，开始解压".format(zip_path))
                    extracted_dir = extract_zip_to_dir(zip_path, app_dir)
                    found_path = find_component_dir(app_dir, search_name, max_depth=2) or extracted_dir
                    component_paths[component_name] = found_path
                    print_success("找到组件 {0}: {1}".format(component_name, found_path))
                    continue

            raise RuntimeError("未找到组件 {0} 的目录或压缩包".format(component_name))

        return component_paths

    def _prepare_backup(self):
        timestamp = get_timestamp()
        self.backup_base_path = self.config.get_backup_base_path(timestamp)
        ensure_dir(self.backup_base_path)
        print_info("备份目录: {0}".format(self.backup_base_path))

    def _confirm_backup_sources(self):
        """在执行前检查 original_path 是否缺失/为空，需人工确认。"""
        enabled_components = self.config.get_enabled_components()
        empty_or_missing = []

        for comp in enabled_components:
            src_path = self.config.get_component_original_path(comp)
            if not src_path:
                empty_or_missing.append("{0}: original_path 未配置".format(comp))
                continue
            if not os.path.exists(src_path):
                empty_or_missing.append("{0}: 路径不存在 {1}".format(comp, src_path))
                continue
            if not os.path.isdir(src_path):
                empty_or_missing.append("{0}: 路径非目录 {1}".format(comp, src_path))
                continue
            try:
                if len(os.listdir(src_path)) == 0:
                    empty_or_missing.append("{0}: 目录为空 {1}".format(comp, src_path))
            except Exception as e:
                empty_or_missing.append("{0}: 检查失败({1}) {2}".format(comp, e, src_path))

        if empty_or_missing:
            print("")
            print("{0}┏━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┓{1}".format(Colors.YELLOW, Colors.NC))
            print("{0}┃{1}  增量部署备份检查: 以下 original_path 缺失/为空，继续可能无法回滚".format(Colors.YELLOW, Colors.NC))
            for line in empty_or_missing:
                print("{0}┃{1}    {2}".format(Colors.YELLOW, Colors.NC, line))
            print("{0}┃{1}  输入 'yes' 继续部署，其他任意键退出。".format(Colors.YELLOW, Colors.NC))
            print("{0}┗━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┛{1}".format(Colors.YELLOW, Colors.NC))

            try:
                user_input = input("{0}您的选择: {1}".format(Colors.BLUE, Colors.NC)).strip()
            except (EOFError, KeyboardInterrupt):
                print_error("用户取消操作")
                sys.exit(1)

            if user_input.lower() != 'yes':
                print_error("用户取消部署")
                sys.exit(0)


    def _deploy_components(self, component_paths):
        enabled_components = self.config.get_enabled_components()
        print_info("开始部署组件(增量)...")
        print("")
        for component_name in enabled_components:
            print_info("==== 开始处理组件: {0} ====".format(component_name))
            if component_name not in component_paths:
                print_warning("跳过组件 {0}（未找到文件）".format(component_name))
                continue
            component_file = component_paths[component_name]
            try:
                # 1. 备份
                original_path = self.config.get_component_original_path(component_name)
                backup_dir = os.path.join(self.backup_base_path, component_name)
                if original_path and os.path.exists(original_path):
                    src_files, src_dirs = self._count_entries(original_path) if os.path.isdir(original_path) else (0, 0)
                    print_info("备份组件 {0} 从 {1} 到 {2} (源文件:{3} 目录:{4})".format(
                        component_name, original_path, backup_dir, src_files, src_dirs))
                    ensure_dir(backup_dir)
                    copy_tree(original_path, backup_dir)
                    dst_files, dst_dirs = self._count_entries(backup_dir)
                    print_success("备份完成: {0}".format(backup_dir))
                    if dst_files == 0 and dst_dirs == 0:
                        print_warning("备份结果为空，请检查源路径内容和权限: {0}".format(original_path))
                else:
                    print_warning("组件 {0} 源路径缺失或不存在，备份跳过".format(component_name))

                # 2. 部署
                install_path = self.config.get_component_install_path(component_name)
                # 兼容历史路径：simulateTrade 旧路径可能位于 base_dir/simulateTrade
                if component_name == 'simulateTrade':
                    try:
                        base_dir = self.config.get_base_dir()
                        legacy_path = os.path.normpath(os.path.join(base_dir, 'simulateTrade'))
                        if os.path.exists(legacy_path) and os.path.normpath(legacy_path) != os.path.normpath(install_path):
                            print_info("检测到 simulateTrade 旧路径，清理: {0}".format(legacy_path))
                            remove_dir(legacy_path)
                    except Exception:
                        pass
                # 清空再复制，避免残留旧文件
                if os.path.exists(install_path):
                    print_info("清空安装目录: {0}".format(install_path))
                    remove_dir(install_path)
                ensure_dir(install_path)
                print_info("复制组件文件: {0} -> {1}".format(component_file, install_path))
                if component_name == 'control_script':
                    # 保留 single/ 目录结构
                    target_dir = os.path.join(install_path, 'single')
                    ensure_dir(target_dir)
                    copy_tree(component_file, target_dir)
                else:
                    copy_tree(component_file, install_path)
                print_success("组件文件复制完成: {0}".format(install_path))

                # 3. 调用增量专用部署器（用于 conf/log 还原）
                deployer_module_name = 'component_deployer.{0}_deployer'.format(component_name)
                func_name = 'update_{0}_config'.format(component_name)
                try:
                    module = importlib.import_module(deployer_module_name)
                    func = getattr(module, func_name, None)
                except ImportError:
                    func = None
                if func:
                    try:
                        func(self.config, install_path, self.backup_base_path)
                    except Exception as e:
                        print_warning("组件 {0} 增量还原执行异常: {1}".format(component_name, e))
            except Exception as e:
                print_error("部署组件 {0} 失败: {1}".format(component_name, str(e)))

    def run(self):
        # 先检查是否 root 用户（Windows 兼容）
        if check_root_user():
            print_error("禁止使用 root 用户运行，请改用业务/普通用户。")
            self._log("检测到 root 用户，增量部署被终止")
            sys.exit(1)

        # 校验备份源是否缺失/为空，需人工确认
        self._confirm_backup_sources()

        # 准备备份目录
        self._prepare_backup()

        # 查找组件
        component_paths = self._find_components()

        # 部署组件
        self._deploy_components(component_paths)

        print_success("增量部署完成")


def main():
    parser = argparse.ArgumentParser(description='增量部署脚本（固定增量模式）')
    parser.add_argument('--config', default='incremental_hosts.ini', help='配置文件路径（默认 incremental_hosts.ini）')
    args = parser.parse_args()
    app = UpdateDeploymentApp(config_file=args.config)
    app.run()

if __name__ == '__main__':
    main()