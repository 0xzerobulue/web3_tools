#!/bin/bash

# 关闭 Chrome 实例脚本
# 用法: ./close.sh <编号> 或 ./close.sh <起始编号> <结束编号>

# 参数处理
if [ $# -eq 1 ]; then
    START=$1
    END=$1
elif [ $# -eq 2 ]; then
    START=$1
    END=$2
else
    echo "用法: $0 <编号> 或 $0 <起始编号> <结束编号>"
    exit 1
fi

# 检查编号是否合法
if ! [[ $START =~ ^[0-9]+$ && $END =~ ^[0-9]+$ && $START -le $END ]]; then
    echo "错误：编号必须是整数，且起始编号 <= 结束编号"
    exit 1
fi

# 限制最多只能同时关闭 10 个实例
COUNT=$((END - START + 1))
if [ "$COUNT" -gt 10 ]; then
    echo "错误：最多只能同时关闭 10 个浏览器实例（当前请求：$COUNT 个）"
    exit 1
fi

# 执行关闭操作
for ((i=START; i<=END; i++)); do
    PROFILE_DIR="$HOME/Chrome_Profiles/Profile_$i"
    echo "尝试关闭使用 $PROFILE_DIR 的 Chrome 实例..."

    pids=$(pgrep -f "Google Chrome.*--user-data-dir=$PROFILE_DIR")

    if [[ -n "$pids" ]]; then
        echo "找到进程 PID: $pids，正在关闭..."
        kill $pids
    else
        echo "未找到使用该目录的进程。"
    fi
done
