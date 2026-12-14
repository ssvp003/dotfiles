import argparse
from sys import argv

parser = argparse.ArgumentParser(description="指定した文字数以下の行を削除します")
parser.add_argument("input_path", help="入力ファイルパス")
parser.add_argument("output_path", help="出力ファイルパス")
parser.add_argument("-m", "--min-length", type=int, default=3, help="残す最小文字数(デフォルト: 3)")

args = parser.parse_args()

with open(args.input_path, "r", encoding="utf-8") as f:
    lines = f.readlines()

filtered_lines = [
    line for line in lines if len(line.rstrip("\r\n")) >= args.min_length
]

with open(args.output_path, "w", encoding="utf-8") as f:
    f.writelines(filtered_lines)
