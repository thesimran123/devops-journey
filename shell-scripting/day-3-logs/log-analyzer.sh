#!/bin/bash

checker_log() {

    if [ ! -f "application.log" ]; then
        echo "ERROR: application.log file does not exist"
        exit 1
    fi

    total=$(wc -l < application.log)

    errors=$(grep -c "ERROR" application.log)
    warnings=$(grep -c "WARNING" application.log)
    critical=$(grep -c "CRITICAL" application.log)

    echo "Total log entries: $total"
    echo "Total errors: $errors"
    echo "Total warnings: $warnings"
    echo "Total critical: $critical"

    # YOUR TASK: Add status logic here
    if [ "$critical" -gt 0 ]; then
      echo "APPLICATION STATUS: CRITICAL"
    elif [ "$errors" -gt 0 ]; then
      echo "APPLICATION STATUS: WARNING"
   else
      echo "APPLICATION STATUS: HEALTHY"
   fi
    

}

checker_log


