checker(){
    if [ -z "$1" ]; then
        echo "No command provided"
        return 1
    fi

    if [ -d "$1" ]; then
        echo "Directory already exists: $1"
        return 0
    else
        mkdir "$1"
        if [ $? -eq 0 ]; then
            echo "SUCCESS: Directory created: $1"
        else
            echo "ERROR: Directory creation failed: $1"
            return 1
        fi
    fi
}

checker "$1"
echo "Script exit code: $?"
