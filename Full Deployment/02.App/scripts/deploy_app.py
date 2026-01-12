#!/usr/bin/env python
# -*- coding: utf-8 -*-
"""
主部署脚本
实现Ansible部署脚本的Python版本
兼容Python2和Python3，只使用标准库
"""

import os
import sys
import argparse

from utils import (
    print_info, print_success, print_warning, print_error,
    get_system_arch, get_system_os, get_timestamp, get_timestamp_short,
    ensure_dir, get_dir_status, find_component_dir, check_root_user,
    get_script_dir, Colors, copy_tree, remove_dir,
    find_component_zip, extract_zip_to_dir, extract_tar_to_dir
)
from config_parser import ConfigParser

import importlib


# Python2/3兼容性处理
try:
    input = raw_input  # Python2
except NameError:
    pass  # Python3


class DeploymentApp:
    """部署应用主类"""
    
    def __init__(self, config_file='hosts.ini', deploy_mode=None):
        """
        初始化部署应用
        
        Args:
            config_file: 配置文件路径（相对于项目根目录）
            deploy_mode: 部署模式 ('full' 或 'increment')，None表示交互式选择
        """
        # 如果配置文件路径不是绝对路径，则相对于项目根目录
        if not os.path.isabs(config_file):
            script_dir = get_script_dir()
            self.config_file = os.path.join(script_dir, config_file)
        else:
            self.config_file = config_file
        
        self.deploy_mode = deploy_mode
        self.config = None
        self.log_file = None
        self.backup_base_path = None
        
        # 加载配置
        self._load_config()
        
        # 初始化日志
        self._init_log()
    
    def _load_config(self):
        """加载配置"""
        print_info("加载配置文件: {0}".format(self.config_file))
        try:
            self.config = ConfigParser(self.config_file)
            print_success("配置文件加载成功")
        except Exception as e:
            print_error("配置文件加载失败: {0}".format(str(e)))
            sys.exit(1)
        
        # 验证关键配置
        base_dir = self.config.get_base_dir()
        if not base_dir:
            print_error("关键配置 base_dir 未定义")
            sys.exit(1)
        
        source_file = self.config.get_source_file()
        print_info("源文件路径: {0}".format(source_file))
        if not source_file:
            print_error("源文件路径未配置")
            sys.exit(1)
        # 规范化路径（去除末尾斜杠）
        source_file = source_file.rstrip('/').rstrip('\\')
        if not os.path.exists(source_file):
            print_error("源文件路径不存在: {0}".format(source_file))
            print_info("当前工作目录: {0}".format(os.getcwd()))
            print_info("项目根目录: {0}".format(get_script_dir()))
            sys.exit(1)
        # 更新配置中的source_file
        self.config.vars['source_file'] = source_file
    
    def _init_log(self):
        """初始化日志"""
        log_dir = os.path.join(get_script_dir(), 'log')
        ensure_dir(log_dir)
        
        timestamp = get_timestamp_short()
        log_filename = 'deploy_app_{0}.log'.format(timestamp)
        self.log_file = os.path.join(log_dir, log_filename)
        
        print_info("日志文件: {0}".format(self.log_file))
        # 立即创建日志文件，满足测试与后续写入
        try:
            with open(self.log_file, 'a') as f:
                pass
        except Exception:
            pass
    
    def _log(self, message):
        """记录日志"""
        if self.log_file:
            try:
                with open(self.log_file, 'a') as f:
                    f.write(message + '\n')
            except:
                pass
    
    def _select_deployment_mode(self):
        """选择部署模式（已拆分脚本：此处固定全量部署）"""
        return 'full'
    
    def _check_full_deployment_confirmation(self):
        """检查全量部署确认"""
        if self.deploy_mode != 'full':
            return True
        
        base_dir = self.config.get_base_dir()
        if not os.path.exists(base_dir):
            return True
        
        dir_status = get_dir_status(base_dir)
        if dir_status == 'not_exists' or dir_status == 'empty':
            return True
        
        # 列出目录内容
        print("")
        print("{0}┏━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┓{1}".format(
            Colors.YELLOW, Colors.NC))
        print("{0}┃{1}  检测到安装目录 {2} 已有文件：".format(
            Colors.YELLOW, Colors.NC, base_dir))
        print("{0}┃{1}".format(Colors.YELLOW, Colors.NC))
        
        try:
            items = os.listdir(base_dir)
            for item in items[:20]:  # 最多显示20个
                print("{0}┃{1}    {2}".format(Colors.YELLOW, Colors.NC, item))
            if len(items) > 20:
                print("{0}┃{1}    ... (还有 {2} 个项目)".format(
                    Colors.YELLOW, Colors.NC, len(items) - 20))
        except:
            pass
        
        print("{0}┃{1}".format(Colors.YELLOW, Colors.NC))
        print("{0}┃{1}  全量部署将删除现有文件，是否继续？".format(Colors.YELLOW, Colors.NC))
        print("{0}┃{1}".format(Colors.YELLOW, Colors.NC))
        print("{0}┃{1}  输入 'yes' 继续，输入其他任意字符退出部署：".format(Colors.YELLOW, Colors.NC))
        print("{0}┗━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┛{1}".format(
            Colors.YELLOW, Colors.NC))
        
        try:
            user_input = input("{0}您的选择: {1}".format(Colors.BLUE, Colors.NC)).strip()
        except (EOFError, KeyboardInterrupt):
            print_error("用户取消操作")
            sys.exit(1)
        
        if user_input.lower() == 'yes':
            return True
        else:
            print_error("用户取消部署")
            sys.exit(0)
    
    def _find_components(self):
        """查找组件目录"""
        source_file = self.config.get_source_file()
        enabled_components = self.config.get_enabled_components()
        
        print_info("查找组件目录...")
        print_info("源文件目录: {0}".format(source_file))
        print_info("启用的组件: {0}".format(', '.join(enabled_components)))
        
        component_paths = {}
        app_dir = os.path.join(source_file, 'app')
        app_tar = os.path.join(source_file, 'app.tar')
        app_prepared = {'ready': False}

        def ensure_app_dir():
            """确保 app 目录存在；如不存在尝试解压 app.tar"""
            if app_prepared['ready']:
                return True
            if os.path.isdir(app_dir):
                app_prepared['ready'] = True
                return True
            if os.path.exists(app_tar):
                print_info("未找到组件目录，尝试解压 app.tar 以获取组件包")
                # 解压到 assets/app 目录（若不存在则创建）
                try:
                    if not os.path.isdir(app_dir):
                        os.makedirs(app_dir)
                except Exception:
                    pass
                extract_tar_to_dir(app_tar, app_dir)
                if os.path.isdir(app_dir):
                    app_prepared['ready'] = True
                    print_success("app.tar 解压完成: {0}".format(app_dir))
                    return True
            return False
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

            # control_script 优先使用 zip（避免误匹配到其他组件内的目录）
            if component_name == 'control_script':
                ensure_app_dir()
                # 方案一：app.tar 解压后在 app/ 下的 control_script*.zip
                zip_path = find_component_zip(app_dir, search_name, max_depth=2)
                if zip_path:
                    print_info("未找到目录，优先处理 app 内 control_script 压缩包 {0}".format(zip_path))
                    try:
                        extracted_dir = extract_zip_to_dir(zip_path, source_file)
                        print_success("解压完成: {0}".format(extracted_dir))
                        found_path = os.path.join(source_file, search_name)
                        if not os.path.isdir(found_path):
                            found_path = extracted_dir
                        component_paths[component_name] = found_path
                        print_success("找到组件 {0}: {1}".format(component_name, found_path))
                        continue
                    except Exception as e:
                        print_error("组件 {0} 解压失败: {1}".format(component_name, e))
                        raise

                # 方案二：assets 根目录已有 control_script 目录（只认顶层，避免误用其他组件内部目录）
                top_level_dir = os.path.join(source_file, search_name)
                if os.path.isdir(top_level_dir):
                    component_paths[component_name] = top_level_dir
                    print_success("找到组件 {0}: {1}".format(component_name, top_level_dir))
                    continue

            found_path = find_component_dir(source_file, search_name, max_depth=2)
            
            if found_path:
                if component_name == 'control_script' and 'message_manage_server' in found_path:
                    found_path = None  # 避免误用其他组件内的 control_script
                else:
                    component_paths[component_name] = found_path
                    print_success("找到组件 {0}: {1}".format(component_name, found_path))
                    continue
            if not found_path:
                # 先在 assets 根目录查找 zip（兼容直接放置 zip 的情况）
                zip_path = find_component_zip(source_file, search_name, max_depth=2)
                if zip_path:
                    print_info("未找到目录，在 assets 中发现压缩包 {0}，开始解压".format(zip_path))
                    try:
                        extracted_dir = extract_zip_to_dir(zip_path, source_file)
                        print_success("解压完成: {0}".format(extracted_dir))
                        found_path = find_component_dir(source_file, search_name, max_depth=2)
                        if not found_path:
                            found_path = extracted_dir
                        component_paths[component_name] = found_path
                        print_success("找到组件 {0}: {1}".format(component_name, found_path))
                        continue
                    except Exception as e:
                        print_error("组件 {0} 解压失败: {1}".format(component_name, e))
                        raise

                # 如果没有 app 目录且存在 app.tar，则尝试解压
                if not os.path.isdir(app_dir) and os.path.exists(app_tar):
                    print_info("未找到目录，尝试解压 app.tar 以获取组件包")
                    try:
                        if not os.path.isdir(app_dir):
                            os.makedirs(app_dir)
                    except Exception:
                        pass
                    extract_tar_to_dir(app_tar, app_dir)
                    if os.path.isdir(app_dir):
                        print_success("app.tar 解压完成: {0}".format(app_dir))

                # 再次在 assets 根目录查找 zip（app.tar 可能解压出压缩包）
                zip_path = find_component_zip(source_file, search_name, max_depth=2)
                if zip_path:
                    print_info("未找到目录，解压 app.tar 后在 assets 中发现压缩包 {0}，开始解压".format(zip_path))
                    try:
                        extracted_dir = extract_zip_to_dir(zip_path, source_file)
                        print_success("解压完成: {0}".format(extracted_dir))
                        found_path = find_component_dir(source_file, search_name, max_depth=2)
                        if not found_path:
                            found_path = extracted_dir
                        component_paths[component_name] = found_path
                        print_success("找到组件 {0}: {1}".format(component_name, found_path))
                        continue
                    except Exception as e:
                        print_error("组件 {0} 解压失败: {1}".format(component_name, e))
                        raise

                # 如果 app 目录存在，则在 app 内先直接查找目录，再查找 zip
                if os.path.isdir(app_dir):
                    dir_in_app = find_component_dir(app_dir, search_name, max_depth=2)
                    if dir_in_app:
                        component_paths[component_name] = dir_in_app
                        print_success("在 app 目录中找到组件 {0}: {1}".format(component_name, dir_in_app))
                        continue
                    zip_path = find_component_zip(app_dir, search_name, max_depth=2)
                    if zip_path:
                        print_info("未找到目录，在 app 内发现压缩包 {0}，开始解压".format(zip_path))
                        try:
                            extracted_dir = extract_zip_to_dir(zip_path, app_dir)
                            print_success("解压完成: {0}".format(extracted_dir))
                            found_path = find_component_dir(app_dir, search_name, max_depth=2)
                            if not found_path:
                                found_path = extracted_dir
                            component_paths[component_name] = found_path
                            print_success("找到组件 {0}: {1}".format(component_name, found_path))
                            continue
                        except Exception as e:
                            print_error("组件 {0} 解压失败: {1}".format(component_name, e))
                            raise

                # 走到这里说明缺少目录且找不到压缩包
                if not os.path.isdir(app_dir) and not os.path.exists(app_tar):
                    print_error("未找到组件 {0} 的目录，且缺少 app/app.tar".format(component_name))
                    raise RuntimeError("未找到组件 {0} 的目录，且缺少 app/app.tar".format(component_name))
                else:
                    print_error("未找到组件 {0} 的目录，且 app 目录中无对应压缩包".format(component_name))
                    raise RuntimeError("未找到组件 {0} 的目录，且 app 目录中无对应压缩包".format(component_name))
        
        return component_paths
    
    def _prepare_backup(self):
        """准备备份目录"""
        if self.deploy_mode == 'increment':
            timestamp = get_timestamp()
            self.backup_base_path = self.config.get_backup_base_path(timestamp)
            ensure_dir(self.backup_base_path)
            print_info("备份目录: {0}".format(self.backup_base_path))

    def _confirm_increment_backup(self):
        """增量部署前提示：源路径为空/缺失会导致备份为空"""
        if self.deploy_mode != 'increment':
            return

        enabled_components = self.config.get_enabled_components()
        empty_or_missing = []

        for comp in enabled_components:
            src_path = self.config.get_component_original_path(comp)
            if not src_path:
                empty_or_missing.append("{0}: 源路径未配置".format(comp))
                continue

            if not os.path.exists(src_path):
                empty_or_missing.append("{0}: 源路径不存在 {1}".format(comp, src_path))
                continue

            if not os.path.isdir(src_path):
                empty_or_missing.append("{0}: 源路径非目录 {1}".format(comp, src_path))
                continue

            try:
                if len(os.listdir(src_path)) == 0:
                    empty_or_missing.append("{0}: 源目录为空 {1}".format(comp, src_path))
            except Exception as e:
                empty_or_missing.append("{0}: 检查失败({1}) {2}".format(comp, e, src_path))

        if empty_or_missing:
            print("")
            print("{0}┏━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┓{1}".format(
                Colors.YELLOW, Colors.NC))
            print("{0}┃{1}  增量部署备份提示:".format(Colors.YELLOW, Colors.NC))
            print("{0}┃{1}  以下组件源路径为空或缺失，备份将为空，继续可能无法回滚:".format(Colors.YELLOW, Colors.NC))
            for line in empty_or_missing:
                print("{0}┃{1}    {2}".format(Colors.YELLOW, Colors.NC, line))
            print("{0}┃{1}  输入 'yes' 继续部署，其他任意键退出。".format(Colors.YELLOW, Colors.NC))
            print("{0}┗━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┛{1}".format(
                Colors.YELLOW, Colors.NC))

            try:
                user_input = input("{0}您的选择: {1}".format(Colors.BLUE, Colors.NC)).strip()
            except (EOFError, KeyboardInterrupt):
                print_error("用户取消操作")
                sys.exit(1)

            if user_input.lower() != 'yes':
                print_error("用户取消部署")
                sys.exit(0)
    
    def _prepare_base_dir(self):
        """准备基础目录"""
        base_dir = self.config.get_base_dir()
        
        if self.deploy_mode == 'full':
            # 全量部署：清空目录
            if os.path.exists(base_dir):
                print_info("清空安装目录: {0}".format(base_dir))
                from utils import remove_dir
                remove_dir(base_dir)
        
        ensure_dir(base_dir)
        print_success("基础目录准备完成: {0}".format(base_dir))
    
    def _deploy_components(self, component_paths):
        """部署组件（新版，按组件名动态调用 deployer）"""
        enabled_components = self.config.get_enabled_components()
        print_info("开始部署组件...")
        print("")
        for component_name in enabled_components:
            if component_name not in component_paths:
                print_warning("跳过组件 {0}（未找到文件）".format(component_name))
                continue
            component_file = component_paths[component_name]
            try:
                # 1. 备份（仅增量部署）
                if self.deploy_mode == 'increment' and self.backup_base_path:
                    original_path = self.config.get_component_original_path(component_name)
                    backup_dir = os.path.join(self.backup_base_path, component_name)
                    if os.path.exists(original_path):
                        print_info("备份组件 {0} 从 {1} 到 {2}".format(component_name, original_path, backup_dir))
                        ensure_dir(backup_dir)
                        copy_tree(original_path, backup_dir)
                        print_success("备份完成: {0}".format(backup_dir))
                # 2. 部署（全量/增量）
                install_path = self.config.get_component_install_path(component_name)
                if self.deploy_mode == 'full':
                    if os.path.exists(install_path):
                        print_info("清空安装目录: {0}".format(install_path))
                        remove_dir(install_path)
                ensure_dir(install_path)
                print_info("复制组件文件到安装目录: {0}".format(install_path))
                if component_name == 'control_script':
                    # 保留 single/ 目录结构：若源本身是 single，则复制到 install_path/single 下
                    target_dir = os.path.join(install_path, 'single')
                    ensure_dir(target_dir)
                    copy_tree(component_file, target_dir)
                else:
                    copy_tree(component_file, install_path)
                print_success("组件文件复制完成: {0}".format(install_path))
                # 3. 配置替换（全量/增量都调用，deployer内部判断）
                try:
                    module_name = "component_deployer.{0}_deployer".format(component_name)
                    func_name = "update_{0}_config".format(component_name)
                    deployer_module = importlib.import_module(module_name)
                    update_func = getattr(deployer_module, func_name, None)
                    if update_func:
                        # 兼容新参数
                        if component_name in ('miniinfo', 'minimanage', 'message_manage_server', 'collection'):
                            update_func(self.config, install_path, self.backup_base_path if self.deploy_mode == 'increment' else None)
                        elif component_name == 'nginx':
                            update_func(self.config, install_path, self.deploy_mode)
                        else:
                            update_func(self.config, install_path)
                        print_success("{0} 配置替换完成".format(component_name))
                    else:
                        print_warning("未找到 {0}，跳过配置替换".format(func_name))
                except Exception as e:
                    print_warning("{0} 配置替换异常: {1}".format(component_name, e))
                print("")
            except Exception as e:
                print_error("组件 {0} 部署失败: {1}".format(component_name, e))
                self._log("组件 {0} 部署失败: {1}".format(component_name, e))
                raise
    
    def run(self):
        """运行部署"""
        try:
            # 禁止 root 用户运行，避免权限混乱
            if check_root_user():
                print_error("禁止使用 root 用户运行，请改用业务/普通用户。")
                self._log("检测到 root 用户，部署被终止")
                sys.exit(1)

            # 选择部署模式（固定全量部署）
            self.deploy_mode = 'full' if not self.deploy_mode else self.deploy_mode
            print_success("已选择：全量部署")
            
            # 检查全量部署确认
            if not self._check_full_deployment_confirmation():
                return
            
            # 显示部署配置
            system_arch = get_system_arch()
            system_os = get_system_os()
            
            print("")
            print("{0}================================================================{1}".format(
                Colors.BLUE, Colors.NC))
            print_info("部署任务初始化完成，准备执行...")
            print("{0}----------------------------------------------------------------{1}".format(
                Colors.BLUE, Colors.NC))
            print_info("配置文件: {0}".format(self.config_file))
            print_info("部署模式: {0}".format(self.deploy_mode))
            print_info("系统架构: {0}".format(system_arch))
            print_info("操作系统: {0}".format(system_os))
            print_info("日志路径: {0}".format(self.log_file))
            print("{0}================================================================{1}".format(
                Colors.BLUE, Colors.NC))
            print("")
            
            # 准备基础目录
            self._prepare_base_dir()
            
            # 查找组件
            component_paths = self._find_components()
            
            # 准备备份
            self._prepare_backup()

            # 增量模式：提示备份目录空/缺失确认
            self._confirm_increment_backup()
            
            # 部署组件
            self._deploy_components(component_paths)
            
            # 部署完成
            print("")
            print_success("✅ 执行成功！")
            if self.deploy_mode == 'increment' and self.backup_base_path:
                print_info("本次备份目录: {0}".format(self.backup_base_path))
            print_info("详细日志请查看: {0}".format(self.log_file))
            
        except KeyboardInterrupt:
            print_error("用户中断部署")
            sys.exit(1)
        except Exception as e:
            print_error("部署失败: {0}".format(str(e)))
            self._log("部署失败: {0}".format(str(e)))
            import traceback
            traceback.print_exc()
            sys.exit(1)


def main():
    """主函数"""
    parser = argparse.ArgumentParser(description='部署应用服务')
    parser.add_argument('--config', '-c', default='hosts.ini',
                        help='配置文件路径 (默认: hosts.ini)')
    parser.add_argument('--mode', '-m', choices=['full', 'increment'],
                        help='部署模式: full(全量) 或 increment(增量)')
    
    args = parser.parse_args()
    
    app = DeploymentApp(config_file=args.config, deploy_mode=args.mode)
    app.run()


if __name__ == '__main__':
    main()

