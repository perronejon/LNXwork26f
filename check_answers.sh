#!/usr/bin/env bash

usage()
{
	echo "usage: $0 {1|2|3|4}" >&2
	exit 1
}

[ "$#" -eq 1 ] || usage

[[ "$1" =~ ^[1-4]$ ]] || usage

ANSWERS="$HOME/.workshop"
USER_ANS="$HOME/answers"
DATA="$HOME/workshop-data"

if [[ ! -d "$ANSWERS" ]]
then
	echo "please run setup.sh!"
fi

n=$1

if [[ "$n" -eq 4 ]]
then
	if [[ -f "$DATA/right_dir/right.txt" ]]
	then
		echo "moved the file to the right directory!"
	else
		echo "try using ls and mv to get the file"
		echo "in the right directory location."
	fi
fi

ans_file="$ANSWERS/answer$n.txt"
user_ans_file="$USER_ANS/answer$n.txt"

[ -r "$user_ans_file" ] || \
	{ echo "$user_ans_file was not created, exiting..." >&2 ; exit 2; }

if diff -q "$user_ans_file" "$ans_file"
then
	echo "answer$n.txt contains the correct answer!"
else
	echo "answer$n.txt is incorrect"
	echo "make sure the output of the cmd"
	echo "command you run matches"
	echo "$USER_ANS/answer$n.txt"
fi
