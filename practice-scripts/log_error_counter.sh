#!/bin/bash

###################################################################################################################################################
#
# Author 	: Manikumar 
# Date   	: 15/01/2026
# Script-name   : Log ERROR counter
# purpose	: To identify the count of ERROR stamp in the provided log file
# usage 	: sh log_error_counter.sh /path/to/logfile
#
##################################################################################################################################################

# condition-1 : checking that the argument count to ensure only one argument is passed

if [ $# -ne 1 ]; then

	echo " Usage : $0 < log_file_path > "
	exit 1

fi

LOG_FILE=$1

#echo "$LOG_FILE"



# condition-2 : check the file is exist and readable or not 

if [ ! -f "$LOG_FILE" ] || [ ! -r "$LOG_FILE" ]; then

	echo " Error : Log file '$LOG_FILE' does not exist or is not readable " >&2
	exit 2
fi

# condition-3 : check the count of ERROR stamps present in the given log file

ERROR_COUNT=$( grep -c "ERROR" "$LOG_FILE" )

# print the output

echo " Total Error count is : $ERROR_COUNT "

exit 0
