#!/bin/bash

echo "============================="
echo "User Management Verification"
echo "============================="

for user in alice admin01 bob charlie david emma; do
	echo ""
	echo "User: $user"

	if id "$user" &>/dev/null; then
		id "$user"
	else
		echo "User does not exist!"
	fi
done

echo ""
echo "=== Department Groups ==="

for group in it hr finance sysadmin sudo; do
	getent group "$group"
done

echo ""
echo "Verification completed."

