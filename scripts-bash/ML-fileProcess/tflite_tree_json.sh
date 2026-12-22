#!/usr/bin/env bash
# 从 tflite JSON 动态打印模型顶层结构
# 用法: ./tflite_tree_json.sh <model.json>

_jf=${1:-}

tflite_tree() {
    local json_file="$1"

    echo "Model (root)"
    jq -r 'keys_unsorted[]' "$json_file" | while read -r key; do
        local type=$(jq -r ".$key | type" "$json_file")
        case "$type" in
            array)
                local len=$(jq ".$key | length" "$json_file")
                echo "├── $key : [$len items]"
                ;;
            object)
                echo "├── $key : {...}"
                ;;
            *)  # 标量：直接显示值
                echo "├── $key : $(jq -r ".$key" "$json_file")"
                ;;
        esac
    done
}

# 参数校验
if [ -z "$_jf" ]; then
    echo "用法: $0 <model.json>" >&2
    exit 1
elif ! command -v jq >/dev/null; then
    echo "错误: 未安装 jq (sudo apt install jq)" >&2
    exit 1
elif ! jq empty "$_jf" 2>/dev/null; then
    echo "错误: '$_jf' 不是合法 JSON 文件" >&2
    exit 1
fi

tflite_tree "$_jf"

