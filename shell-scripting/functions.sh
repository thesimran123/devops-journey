
#!/bin/bash

check_directory() {
    local dir=logs
    if [ -d "$dir" ]; then
        echo "Directory $dir exists."
    else
        echo "Directory $dir does not exist."
    fi
}


check_directory