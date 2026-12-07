#!/bin/bash

##################################
# Check for Tenable Nessus agent
##################################

nessus_cli="/Library/NessusAgent/run/sbin/nessuscli"

if [ -x "$nessus_cli" ]; then
	echo "<result>Installed</result>"
else
	echo "<result>Not Installed</result>"
fi

exit 0