
#!/bin/bash

missing=0
found=0

for file in app.log error.log system.log
do
    if [ -f "$file" ]; then
        echo "FOUND: $file"
        found=$((found + 1))
    else
        echo "MISSING: $file"
        missing=$((missing + 1))
    fi
done

echo "----------------------"
echo "Total files found: $found"
echo "Total files missing: $missing"
