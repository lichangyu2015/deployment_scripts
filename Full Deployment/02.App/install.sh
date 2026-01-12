#!/bin/bash

# 颜色定义
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# 彩色输出函数
print_info() {
    echo -e "${BLUE}[INFO]${NC} $1"
}
print_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}
print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}
print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# 获取脚本所在目录
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# 从路径推断用户名（如 /home/dfitc/... 或 /Users/dfitc/...）
extract_user_from_path() {
    local path="$1"
    local norm
    norm="$(cd "$path" && pwd)"
    IFS='/' read -ra parts <<< "$norm"
    for idx in "${!parts[@]}"; do
        if [[ "${parts[$idx]}" == "home" || "${parts[$idx]}" == "Users" || "${parts[$idx]}" == "users" ]]; then
            next_idx=$((idx+1))
            if [[ -n "${parts[$next_idx]-}" ]]; then
                echo "${parts[$next_idx]}"
                return
            fi
        fi
    done
    echo ""
}

# 检查运行用户
CURRENT_USER=$(whoami)
EXPECTED_USER=$(extract_user_from_path "$SCRIPT_DIR")
if [ "$CURRENT_USER" == "root" ]; then
    print_warning "检测到当前使用 root 用户运行。"
    print_warning "建议使用业务用户（如 dfitc）运行此脚本，以避免文件权限混乱。"
    echo ""
    exit 1
fi
if [ -n "$EXPECTED_USER" ] && [ "$CURRENT_USER" != "$EXPECTED_USER" ]; then
    print_error "执行用户与脚本路径不一致，路径用户: $EXPECTED_USER，当前用户: $CURRENT_USER"
    #exit 1
fi

# 检查Python是否可用
check_python() {
    # 优先使用python3
    if command -v python3 &> /dev/null; then
        PYTHON_CMD="python3"
        PYTHON_VERSION=$(python3 --version 2>&1 | awk '{print $2}')
    elif command -v python &> /dev/null; then
        PYTHON_CMD="python"
        PYTHON_VERSION=$(python --version 2>&1 | awk '{print $2}')
    else
        print_error "未找到Python解释器，请先安装Python"
        exit 1
    fi
    
    # 检查Python版本
    PYTHON_MAJOR=$(echo $PYTHON_VERSION | cut -d. -f1)
    PYTHON_MINOR=$(echo $PYTHON_VERSION | cut -d. -f2)
    
    if [ "$PYTHON_MAJOR" -lt 2 ]; then
        print_error "Python版本过低，需要Python 2.6+ 或 Python 3.x"
        exit 1
    fi
    
    print_info "使用Python: $PYTHON_CMD ($PYTHON_VERSION)"
}

# 检查Python
check_python

# 设置默认参数（全量部署固定，不再支持传入模式）
CONFIG_FILE="$1"

# 检查参数
if [ -z "$CONFIG_FILE" ]; then
    CONFIG_FILE="hosts.ini"
fi

# 检查配置文件是否存在
if [ ! -f "$CONFIG_FILE" ]; then
    print_error "错误：配置文件 '$CONFIG_FILE' 不存在"
    exit 1
fi

PYTHON_ARGS=()

cd "$SCRIPT_DIR"

# 检查scripts/deploy_app.py是否存在
if [ ! -f "scripts/deploy_app.py" ]; then
    print_error "错误：scripts/deploy_app.py 不存在"
    exit 1
fi


# 日志目录和文件名
LOG_DIR="log"
if [ ! -d "$LOG_DIR" ]; then
    mkdir "$LOG_DIR"
fi
LOG_FILE="$LOG_DIR/deploy_app_$(date +%Y%m%d%H%M%S).log"

print_info "开始执行部署脚本..."
echo "日志输出到: $LOG_FILE"
echo ""


# 执行Python脚本，输出同时写入日志和终端，-u 保证输出实时刷新
$PYTHON_CMD -u scripts/deploy_app.py --config "$CONFIG_FILE" 2>&1 | tee "$LOG_FILE"

# 获取退出码
EXIT_CODE=$?

if [ $EXIT_CODE -eq 0 ]; then
    print_success "✅ 执行成功！"
else
    print_error "❌ 执行失败！退出码: $EXIT_CODE"
fi

exit $EXIT_CODE

