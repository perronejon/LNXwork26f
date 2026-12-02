#!/usr/bin/env bash

set -eu
DATA="$HOME/workshop-data"
ANSWERS="$HOME/.workshop"
USER_ANS="$HOME/answers"
rm -rf "$DATA" "$ANSWERS"
mkdir -p "$ANSWERS" "$DATA" "$USER_ANS"

touch $ANSWERS/answer{1..5}.txt

# question 1 - word in file

word=$(awk 'length($1) <= 6' /usr/share/dict/words | \
	grep -v "'" | \
	shuf -n 1)

echo "$word" | tee "$DATA/message.txt" "$ANSWERS/answer1.txt" > /dev/null

# question 2 - first and last word


N=$((RANDOM % 40 + 10))
words=$(awk 'length($1) <= 6' /usr/share/dict/words | \
	grep -v "'" | \
	shuf -n $N)

echo "$words" | tee "$DATA/message1.txt" > /dev/null
head -1 "$DATA/message1.txt" > "$ANSWERS/answer2.txt"
tail -1 "$DATA/message1.txt" >> "$ANSWERS/answer2.txt"

# question 3 - number of files

mkdir -p "$DATA/logs"

N=$((RANDOM % 20 + 10))

for i in $(seq 1 $N)
do
	touch "$DATA/logs/item$i.log"
done

ls "$DATA/logs" | wc -l >> "$ANSWERS/answer3.txt"

# question 4 - moving files

mkdir -p $DATA/{wrong,right}_dir
touch "$DATA/wrong_dir/right.txt"

