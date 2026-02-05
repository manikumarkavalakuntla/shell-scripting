#!/bin/bash

#######################################################################################################################
#
# Author 	: Mani Kumar
# Date		: 22/01/2026
# Script Name	: User Accounts Audit
# Purpose 	: To generate a user audit report which consists all non-system users 
# Usage		: ./user-account-audit.sh
# Constraints	: Users with UID ≥ 1000,Exclude the nobody user,Output only:Username,UID
#
#######################################################################################################################

USER_AUDIT_REPORT="/home/manikumar/shell-scripting/Testing-files/user-audit-report.txt"

if [ ! -r "/etc/passwd" ]; then
	echo "ERROR : /etc/passwd file is not readable"
	exit 1
else
	echo "USERNAME UID" > $USER_AUDIT_REPORT
	awk -F: '$3 >= 1000 && $3 < 65534 {print $1,$3}' /etc/passwd >> "$USER_AUDIT_REPORT"
	cat "$USER_AUDIT_REPORT"
fi
