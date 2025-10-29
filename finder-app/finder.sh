#/bin/bash
if [ $# -eq 2 ]
	then
	
	if [ -d $1 ]
		then
		
		fileCount=$(grep -l "$2" "$1"/* 2>/dev/null | wc -l)
		lineCount=$(grep -o "$2" "$1"/* 2>/dev/null | wc -l)
		echo The number of files are "$fileCount" and the number of matching lines are "$lineCount"
	else
		echo  $1 'is not a directory'
		exit 1
	fi
else
	echo 'Not the right number of arguments. Expected 2 received' $#
	exit 1
fi

