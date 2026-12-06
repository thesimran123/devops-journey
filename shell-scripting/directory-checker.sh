#!/bin/bash

check_dir(){

    dir="$1"

    if [ -z "$1" ]; then
        echo "No directory provided"
        return 1
    fi

    if [ -d "$dir" ]; then
        echo "Directory exists: $dir"
    else
        echo "Directory does not exist: $dir"
    fi
}

check_dir "$1"