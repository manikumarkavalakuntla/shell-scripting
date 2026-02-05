#!/bin/bash

####################################################################################################################################################
#
# Author	: Manikumar
# Date 		: 19/01/2026
# Script Name	: File Size Report
# Purpose 	: This script is used to identify the larger files and sending the report before deleting from the server
# usage 	: ./file-size-report.sh
#
####################################################################################################################################################


# Step-1 : Initialize the variables

BACKUP_DIR_PATH="/home/manikumar/dummy-data/backups"
MAX_FILE_SIZE="200M"
FILE_SIZE_REPORT_PATH="/home/manikumar/dummy-data/backup"
REPORT_FILE="$FILE_SIZE_REPORT_PATH/file_size_report.txt"

# Step-2 : Check if the backup directory is exists or not 

if [ ! -d "$BACKUP_DIR_PATH" ]; then

	echo "ERROR: Backup directory does not exist: $BACKUP_DIR_PATH"
	exit 1

fi

# Step-3 : Validate Report directory

if [ ! -d "$FILE_SIZE_REPORT_PATH" ]; then

	echo " ERROR : Report directory does not exist : $REPORT_FILE "

	exit 1
fi


# Step-4 : clear old report file 

>"$REPORT_FILE"

#Step-5 : write logic to find the files which are having size more than 200MB

COUNTER=0

while IFS=read -r file
do
	ls -lh "$file" >> "$REPORT_FILE"
	((COUNTER ++))
done< <(find "$BACKUP_DIR_PATH" -type f -size +"$MAX_FILE_SIZE")


if [ "$COUNTER" -eq 0 ]; then 

	echo "RESULT: No files larger than 200MB found"
	exit 0

else
	echo "Total number of files found : $COUNTER"
	echo "Report generated at $(date): $REPORT_FILE"
	echo "-----------------------------------" >> "$REPORT_FILE"
	exit 0

fi



