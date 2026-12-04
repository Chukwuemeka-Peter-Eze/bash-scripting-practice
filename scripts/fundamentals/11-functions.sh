#!/bin/bash

# Functions with parameters. A function should do one thing
# and should not take too many parameters.
# Usage: ./11-functions.sh

output_dir="practice-output"
mkdir -p "$output_dir"

# $1 = file name, $2 = true if it should be executable
function create_file() {
    local file_name="$1"
    local is_shell_script="$2"

    touch "$file_name"
    echo "file $file_name created"

    if [ "$is_shell_script" = true ]
    then
        chmod u+x "$file_name"
        echo "added execute permission"
    fi
}

create_file "$output_dir/file.txt"
create_file "$output_dir/Python.py"
create_file "$output_dir/index.html"
create_file "$output_dir/myscript.sh" true
