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

if [[ ! -d "$ANSWERS" ]]
then
	echo "please run setup.sh!"
fi

n=$1

ans_file="$ANSWERS/answer$n.txt"
user_ans_file="$USER_ANS/answer$n.txt"

[ -r "$user_ans_file" ] || \
	{ echo "$user_ans_file was not created, exiting..." >&2 ; exit 2; }

if diff -q "$user_ans_file" "$ans_file"
then
	echo "$n correct answer!"
else
	echo "incorrect, make sure the output"
	echo "of the command you run matches"
	echo "what is in the answer file you"
	echo "provided in $USER_ANS"
fi
