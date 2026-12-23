#!/bin/bash

while true
do
	echo "=============="
	echo "Time: $(date)"
	echo "Hostname: $(hostname)"
	uptime
	free -h
	df -h /
	sleep 30
done
