#!/bin/bash

tmp=/tmp/$$

echo "input 2 arguments" > $tmp-args	# 回答準備：引数の数
echo "input natural number" > $tmp-nat	# 回答準備：数字以外

ERROR_EXIT () {
	echo "$1" >&2	# エラーメッセージを標準エラー出力に表示
	rm -f $tmp-*	# 作成したファイルの削除
	exit 1		# エラーとしてスクリプトを終了
}	

# テスト開始
# TEST1：引数なし
./gcd.sh 2> $tmp-ans && ERROR_EXIT "error in test1-1"
diff $tmp-ans $tmp-args || ERROR_EXIT "error in test1-2"

# TEST2；引数1個
./gcd.sh 3 2> $tmp-ans && ERROR_EXIT "error in test2-1"
diff $tmp-ans $tmp-args || ERROR_EXIT "error in test2-2"

# TEST3：引数3個
./gcd.sh 1 2 3 2> $tmp-ans && ERROR_EXIT "error in test3-1"
diff $tmp-ans $tmp-args || ERROR_EXIT "error in test3-2"

# TEST4：文字を入力
./gcd.sh a b 2> $tmp-ans && ERROR_EXIT "error in test4-1"
diff $tmp-ans $tmp-nat || ERROR_EXIT "error in test4-2"

# TEST5：負数を入力
./gcd.sh -3 6 2> $tmp-ans && ERROR_EXIT "error in test5-1"
diff $tmp-ans $tmp-nat || ERROR_EXIT "error in test5-2"

# TEST6：正常 6と9の最大公約数は3
echo "3" > $tmp-ans
./gcd.sh 6 9 > $tmp-result
diff $tmp-ans $tmp-result || ERROR_EXIT "error in test6"

# TEST7：正常 7と13の最大公約数は1
echo "1" > $tmp-ans
./gcd.sh 7 13 > $tmp-result
diff $tmp-ans $tmp-result || ERROR_EXIT "error in test7"

# 後処理
rm -f $tmp-*
