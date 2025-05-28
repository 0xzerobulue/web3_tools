#!/bin/bash

# 校验参数数量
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

# 校验是否为合法数字，且起始编号 <= 结束编号
if ! [[ $START =~ ^[0-9]+$ && $END =~ ^[0-9]+$ && $START -le $END ]]; then
  echo "错误：编号必须是整数，并且起始编号 <= 结束编号"
  exit 1
fi

# 限制一次最多打开 10 个实例
COUNT=$((END - START + 1))
if [ "$COUNT" -gt 10 ]; then
  echo "错误：最多只能同时打开 10 个浏览器实例（当前请求：$COUNT 个）"
  exit 1
fi

# 创建用户数据目录并启动多个 Chrome 实例
for ((i=START; i<=END; i++)); do
  PROFILE_DIR="$HOME/Chrome_Profiles/Profile_$i"

  # 如果目录不存在就创建
  if [ ! -d "$PROFILE_DIR" ]; then
    mkdir -p "$PROFILE_DIR"
  fi

  # 构造 HTML 页面
  HTML_CONTENT="<html><head><meta charset='UTF-8'></head><body><h1>浏览器 $i</h1></body></html>"
  HTML_CONTENT_ENCODED=$(echo "$HTML_CONTENT" | jq -s -R -r @uri)

  # 启动 Chrome 并加载页面
  open -na "Google Chrome" --args --user-data-dir="$PROFILE_DIR" \
  "data:text/html;charset=UTF-8,${HTML_CONTENT_ENCODED}"
done
