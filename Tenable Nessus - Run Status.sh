#!/bin/bash

##################################
# Check for Tenable Nessus agent run status
##################################

nessus_cli="/Library/NessusAgent/run/sbin/nessuscli"

if [ -x "$nessus_cli" ]; then
	runStatus=$("$nessus_cli" agent status | grep Running:)
	echo "<result>$runStatus</result>"
else
	echo "<result>Not Installed</result>"
fi

exit 0