#!/bin/bash

# Lab 03 - Company File Server Permissions

set -e

if [ "$EUID" -ne 0 ]; then
	echo "Please run this script with sudo"
	exit 1
fi

BASE="/srv/company"

#Required groups from Lab 02
for group in it hr finance; do
	if ! getent group "$group" > /dev/null; then
		echo "Required group '$group' does not exit."
		exit 1
	fi
done

# Create department directories
mkdir -p "$BASE"/{it,hr,finance,shared,private}

# Department ownership
chown root:it "$BASE/it"
chown root:hr "$BASE/hr"
chown root:finance "$BASE/finance"

# Department permissions with SGID
chown 2770 "$BASE/it"
chown 2770 "$BASE/hr"
chown 2770 "$BASE/finance"

# Shared directory with Sticky Bit
chown root:root "$BASE/shared"
chmod 1777 "$BASE/shared"

# Private directory
chown root:root "$BASE/private"
chmod 700 "$BASE/private"

echo "Company directory permissions configured."
echo
echo "Directory summary:"
ls -ld "$BASE"/*
