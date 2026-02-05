#!/bin/bash

####################################################################################################################################################
#
# Author	: Manikumar
# Date		: 16/01/2026
# Script Name 	: Backups deletion script
# Purpose	: This script purpose is to find and delting the older backup files 
# Usage		: ./backup_deletion.sh
# Constraints 	: Do NOT delete directories 
# 		  Log deleted filenames to a log file
#
####################################################################################################################################################


# Initializing the variables

BACKUP_DIR_PATH="/home/manikumar/dummy-data/backup"
LOG_FILE_PATH="/home/manikumar/dummy-data/logs/backup_remove.log"
DAYS=7

# Condition-1 : check the directory exists or not 

if [ ! -d "$BACKUP_DIR_PATH" ];then

	echo "ERROR : $BACKUP_DIR_PATH directory not exists !"
	
	exit 1

fi

# Condition-2 : check the backup files and remove the older backup file more than 7 days

DELETE_COUNT=0

while IFS= read -r -d '' file

do
	echo "$(date '+%Y-%m-%d %H:%M:%S') $file is deleted from $BACKUP_DIR_PATH">>"$LOG_FILE_PATH"
	
	rm -f "$file"

	((DELETE_COUNT++))

done < <(find "$BACKUP_DIR_PATH" -type f -mtime "+$DAYS" -print0)
