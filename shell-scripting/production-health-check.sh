#!/bin/bash


echo "================================"
echo "     APPLICATION HEALTH CHECK"
echo "================================"

missing=0
checked=0
found=0

for file in app.log error.log system.log server.log database.log
do
   if [ -f "$file" ]; then
        echo "OK: $file"
        found=$((found + 1))
   else
        echo "MISSING: $file"
        missing=$((missing + 1))
   fi
   checked=$((checked + 1))
done

if [ $missing -eq 0 ]; then
    echo "APPLICATION STATUS: HEALTHY"
else
    echo "APPLICATION STATUS: WARNING"
fi

echo "----------------------"
echo "Total files checked: $checked"
echo "Total files found: $found"
echo "Total files missing: $missing"