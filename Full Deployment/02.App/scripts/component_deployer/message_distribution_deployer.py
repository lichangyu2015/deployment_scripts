# -*- coding: utf-8 -*-
# message_distribution 部署与配置逻辑
from utils import print_info
import os


def update_message_distribution_config(config, component_install_path):
    """设置 message_distribution 配置中的 mini_server_path 指向当前安装路径。"""
    print_info("message_distribution 部署路径: {0}".format(component_install_path))

    conf_file = os.path.join(
        component_install_path,
        'server_message_distribution',
        'conf',
        'message_distribution.toml'
    )
    if not os.path.exists(conf_file):
        return

    bin_path = os.path.join(component_install_path, 'server_message_distribution', 'bin')

    try:
        try:
            import io
        except ImportError:
            io = None
        def compat_open(filename, mode='r', encoding=None):
            if io is not None and encoding is not None:
                return io.open(filename, mode, encoding=encoding)
            return open(filename, mode)

        with compat_open(conf_file, 'r', encoding='utf-8') as f:
            lines = f.readlines()

        new_lines = []
        found_mini_server_path = False
        for line in lines:
            if line.strip().startswith('mini_server_path'):
                indent = line[:len(line) - len(line.lstrip())]
                fixed = '{0}mini_server_path = "{1}"\n'.format(indent, bin_path)
                new_lines.append(fixed)
                found_mini_server_path = True
            else:
                new_lines.append(line)

        if not found_mini_server_path:
            new_lines.append('mini_server_path = "{0}"\n'.format(bin_path))

        with compat_open(conf_file, 'w', encoding='utf-8') as f:
            f.writelines(new_lines)
    except Exception:
        # 配置改写失败时不终止部署，保持原始文件
        pass
