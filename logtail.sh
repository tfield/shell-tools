#!/bin/sh
# Thank you to https://unix.stackexchange.com/questions/8414/how-to-have-tail-f-show-colored-output
# fflush() after every line: without it awk block-buffers into a pipe, and a reader of
# `tail -f log | grep ...` never sees the last lines.

tail "$@" | awk '
	/FATAL|ERROR|SEVERE/ {c = "\033[31m"}
	/WARN/ && !c {c = "\033[33m"}
	/INFO|NOTIFICATION/ && !c {c = "\033[32m"}
	/TRACE/ && !c {c = "\033[36m"}
	{print (c ? c $0 "\033[39m" : $0); c = ""; fflush()}
'
