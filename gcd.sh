#!/bin/bash

# 引数の数が2つでない場合
if [ $# -ne 2 ]; then
	echo "input 2 arguments" 1>&2	#エラーメッセージを標準エラー出力に表示
	exit 1
fi

# 数値かどうかをチェック exprに数字以外を渡すと終了ステータスが2以上になる
expr $1 + $2 > /dev/null 2>&1
if [ $? -ge 2 ]; then	# 終了ステータスが2以上の場合
	echo "input natural number" 1>&2	# エラーメッセージを標準エラー出力に表示
	exit 1
fi

# 自然数かどうかをチェック 0以下はNG
if [ $1 -le 0 ] || [ $2 -le 0 ]; then
	echo "input natural number" 1>&2	# エラーメッセージを標準エラー出力に表示
	exit 1
fi

# ユークリッドの互除法で最大公約数を計算
# 余りが0になるまで繰り返す
while [ $2 -ne 0 ]; do
	remainder=$(expr $1 % $2)	# $1を$2で割った余りを計算
	set $2 $remainder		# $1←$2、$2←余りに更新
done

# 余りが0になった時$1が最大公約数
echo $1
