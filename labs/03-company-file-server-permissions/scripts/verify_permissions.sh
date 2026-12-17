#!/bin/bash

# Lab 03 - Permission Verification


BASE="/srv/company"

echo "===========Company Directory Permissions=========="

for dir in it hr finance shared private; do
	echo
	echo "Directory: $BASE/$dir"

	if [ -d "$BASE/$dir" ]; then
		ls -ld "$BASE/$dir"
		stat -c "Owner: %U | Group: %G | Mode: %a" "$BASE/$dir"
	else
		echo "Directory does not exit"
 	fi
done

echo 
echo "========ACL Information========"
if [ -f "$BASE/it/shared-project.txt" ]; then
    getfacl "$BASE/it/shared-project.txt"
else
    echo "ACL test file not found."
fi

echo
echo "Verification completed."
