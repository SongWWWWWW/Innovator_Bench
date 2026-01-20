import json
import glob
import os
import sys

def merge_json_lists(prefix):
    # 1. 查找所有匹配前缀的 .json 文件
    search_pattern = f"{prefix}*.json"
    files = glob.glob(search_pattern)
    
    # 定义输出文件名
    output_filename = f"{prefix}_merged.json"
    
    # 如果输出文件已存在，从列表中排除它，避免重复读取
    if output_filename in files:
        files.remove(output_filename)
        
    if not files:
        print(f"错误: 未找到前缀为 '{prefix}' 的 .json 文件。")
        return

    merged_list = []
    
    print(f"找到 {len(files)} 个文件，准备合并...")

    for fname in sorted(files):
        try:
            with open(fname, 'r', encoding='utf-8') as f:
                data = json.load(f)
                
                # 检查内容是否为列表
                if isinstance(data, list):
                    merged_list.extend(data)
                    print(f"  [成功] 已合并: {fname} (包含 {len(data)} 条数据)")
                else:
                    print(f"  [跳过] {fname} 的内容不是 List 格式。")
                    
        except Exception as e:
            print(f"  [失败] 读取 {fname} 时出错: {e}")

    # 3. 将合并后的列表写入新文件
    try:
        with open(output_filename, 'w', encoding='utf-8') as f:
            # indent=4 让输出的 JSON 更具可读性，如果文件极大可以去掉 indent 减小体积
            json.dump(merged_list, f, ensure_ascii=False, indent=4)
        
        print(f"\n合并完成！")
        print(f"输出文件: {output_filename}")
        print(f"总计元素数量: {len(merged_list)}")
    except Exception as e:
        print(f"写入文件时出错: {e}")

if __name__ == "__main__":
    if len(sys.argv) < 2:
        print("使用方法: python merge_json.py <文件前缀>")
    else:
        merge_json_lists(sys.argv[1])