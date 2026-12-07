#!/bin/bash

##################################
# Check for Tenable Nessus agent link server
##################################

nessus_cli="/Library/NessusAgent/run/sbin/nessuscli"

if [ -x "$nessus_cli" ]; then
	linkedServer=$("$nessus_cli" agent status | grep 'Linked to:' | awk 'NR==1 {print $3}')
	echo "<result>$linkedServer</result>"
else
	echo "<result>Not Installed</result>"
fi

exit 0