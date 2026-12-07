#!/bin/bash

##################################
# Check for Tenable Nessus agent last communications
##################################

nessus_cli="/Library/NessusAgent/run/sbin/nessuscli"

if [ -x "$nessus_cli" ]; then
	lastcomm=$("$nessus_cli" agent status | grep 'Last successful connection with controller:' | awk -F': ' '{print $2}')
	echo "<result>$lastcomm</result>"
else
	echo "<result>Not Installed</result>"
fi

exit 0