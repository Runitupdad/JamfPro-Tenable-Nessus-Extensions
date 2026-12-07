#!/bin/bash

##################################
# Check for Tenable Nessus agent
##################################

nessus_cli="/Library/NessusAgent/run/sbin/nessuscli"

if [ -x "$nessus_cli" ]; then
	# Extracts the version number (e.g., 10.7.1) from the first line of output
	version=$("$nessus_cli" -v | awk 'NR==1 {print $4}')
	echo "<result>$version</result>"
else
	echo "<result>Not Installed</result>"
fi

exit 0