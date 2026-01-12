# -*- coding: utf-8 -*-
# control_script 增量部署：保持与全量相同的拷贝与扁平化逻辑
from utils import print_info, print_warning, replace_file_content
import os
import shutil


def update_control_script_config(config, component_install_path, backup_base_path=None):
    print_info("control_script 增量后处理: {0}".format(component_install_path))

    # 不再清空/复制，增量流程已由主逻辑完成复制；仅做扁平化
    try:
        nested = os.path.join(component_install_path, 'control_script')
        if os.path.isdir(nested):
            double_nested = os.path.join(nested, 'control_script')
            target_move_from = double_nested if os.path.isdir(double_nested) else nested
            if target_move_from != component_install_path:
                print_info("检测到 control_script 目录嵌套，开始扁平化处理")
                for item in os.listdir(target_move_from):
                    src_path = os.path.join(target_move_from, item)
                    dst_path = os.path.join(component_install_path, item)
                    if os.path.exists(dst_path):
                        continue
                    try:
                        os.rename(src_path, dst_path)
                    except OSError:
                        if os.path.isfile(src_path):
                            shutil.copy2(src_path, dst_path)
                        else:
                            shutil.copytree(src_path, dst_path)
                try:
                    shutil.rmtree(nested)
                except Exception:
                    pass
                print_info("已完成 control_script 目录扁平化")
    except Exception as e:
        print_warning("扁平化 control_script 时出错: {0}".format(e))

    # 替换 single/var_define.sh（或根目录）中的 fip_path 为 base_dir
    try:
        base_dir = config.get_base_dir() if hasattr(config, 'get_base_dir') else None
        # 兼容两种布局：
        # 1) install_path/single/var_define.sh
        # 2) install_path/var_define.sh（zip 顶层为 single 时被复制到根）
        single_dir = os.path.join(component_install_path, 'single')
        root_dir = component_install_path
        base_dir_for_files = single_dir if os.path.isdir(single_dir) else root_dir
        var_define = os.path.join(base_dir_for_files, 'var_define.sh')
        control_sh = os.path.join(base_dir_for_files, 'control.sh')
        if base_dir and os.path.isfile(var_define):
            pattern = r'(fip_path\s*=\s*")([^"]*)(")'
            replacement = r'\1{0}\3'.format(base_dir)
            replaced = replace_file_content(var_define, pattern, replacement, backup=True)
            if replaced:
                print_info("已将 var_define.sh 的 fip_path 设置为 base_dir: {0}".format(base_dir))
        if os.path.isfile(control_sh):
            try:
                import stat
                mode = os.stat(control_sh).st_mode
                os.chmod(control_sh, mode | stat.S_IXUSR | stat.S_IXGRP | stat.S_IXOTH)
            except Exception:
                pass
    except Exception as e:
        print_warning("更新 control_script fip_path 时出错: {0}".format(e))

    print_info("control_script 增量处理完成")
