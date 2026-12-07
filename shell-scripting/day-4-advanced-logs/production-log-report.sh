#!/bin/bash

checker(){
   if [ ! -f "application.log" ]; then
        echo "ERROR: application.log file does not exist"
        exit 1
    fi

    total=$(wc -l < application.log)
    errors=$(grep -c "ERROR" application.log)
    warnings=$(grep -c "WARNING" application.log)
    critical=$(grep -c "CRITICAL" application.log)
    info=$(grep -c "INFO" application.log)
    
    echo "Total log entries: $total"
    echo "INFO entries: $info"
    echo "WARNING entries: $warnings"
    echo "ERROR entries: $errors"
    echo "CRITICAL entries: $critical"

    if [ "$critical" -gt 0 ]; then
        echo "STATUS: CRITICAL"
    elif [ "$errors" -gt 0 ]; then
        echo "STATUS: WARNING"
    else
        echo "STATUS: HEALTHY"
    fi
}

checker
