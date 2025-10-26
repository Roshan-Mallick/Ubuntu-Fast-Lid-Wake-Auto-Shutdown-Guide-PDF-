#!/bin/bash
set -euo pipefail
LID_STATE_FILE="/proc/acpi/button/lid/LID0/state"
LAST_CLOSED_FILE="/tmp/lid_last_closed"
TIMEOUT=1200 # 20 minutes in seconds
if [[ ! -f "$LID_STATE_FILE" ]]; then
echo "Lid state file not found!"
exit 1
fi
if grep -q "closed" "$LID_STATE_FILE"; then
if [[ ! -f "$LAST_CLOSED_FILE" ]]; then
date +%s &gt; "$LAST_CLOSED_FILE"
else
LAST_TIME=$(&lt;"$LAST_CLOSED_FILE")
NOW=$(date +%s)
if (( NOW - LAST_TIME &gt;= TIMEOUT )); then
systemctl poweroff
fi
fi
else
rm-f "$LAST_CLOSED_FILE"
fi
