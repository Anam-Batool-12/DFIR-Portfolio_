#!/bin/bash

BASELINE="./baseline.sha256"
TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')

RESULT=$(sha256sum -c "$BASELINE" 2>&1)

if echo "$RESULT" | grep -q "FAILED"; then
    echo "[$TIMESTAMP]  ALERT: File tampered!" | tee -a fim_alerts.log
    echo "$RESULT" | tee -a fim_alerts.log
else
    echo "[$TIMESTAMP] All files INTACT." | tee -a fim_alerts.log
fi
