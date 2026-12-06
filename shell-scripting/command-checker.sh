#!/bin/bash

if [ -d "test-folder-3" ]; then
    echo "Directory already exists: test-folder-3"
else
    mkdir test-folder-3

    if [ $? -eq 0 ]; then
        echo "Directory created successfully: test-folder-3"
    else
        echo "ERROR: Directory creation failed"
    fi
fi
