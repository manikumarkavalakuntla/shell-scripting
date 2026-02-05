#!/bin/bash

###############################################################################################################################################################################################
#
# AUTHOR 	: Mani Kumar
# DATE		: 04/01/2026
# SCRIPT NAME 	: Log file error analyser
# PURPOSE	: This script is used to analyse the given log file and counting the error,warning,and info labels
# USAGE		: ./log_file_analyser.sh
# CONSTRAINTS	: Handle missing file
# 		  Case-insensitive matching
#
###############################################################################################################################################################################################

LOG_FILE="$1"

echo "$LOG_FILE"

