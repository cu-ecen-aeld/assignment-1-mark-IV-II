#/bin/bash
if [ $# -eq 2 ]
	then
	mkdir -p "$(dirname "$1")"
	echo "$2" >"$1"
else
	echo 'Not the right number of arguments. Expected 2 received' $#
	exit 1
fi
