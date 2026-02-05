#!/bin/bash

####################################################################################################################################################
#
# Author	: manikumar
# Date		: 15/01/2026
# Script name 	: Disk Usage Alert
# Purpose 	: To monitor the system disk usage
# Usage 	: ./disk_usage_alert.sh
#
###################################################################################################################################################


# Condition-1 : Find the disk usage 

DISK_USAGE="$( df -Th / | awk 'NR==2 {print $6}' )"

#echo "$DISK_USAGE"

NUM_OF_DISK=${DISK_USAGE%\%}

#echo "$NUM_OF_DISK"

# Condition to check the disk storage is in normal usage or in warning or in critical state

if [ "$NUM_OF_DISK" -le 80 ]; then
	
	echo "Disk usage is under control"
	echo "Disk usage : $NUM_OF_DISK"

	exit 0

elif [ "$NUM_OF_DISK" -gt 80 ] && [ "$NUM_OF_DISK" -le 90 ]; then

	echo "WARNING: Disk usage on / is $DISK_USAGE"

	exit 1

else

	echo "CRITICAL: Disk usage on / is $DISK_USAGE"

	exit 2
fi

