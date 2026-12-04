#!/bin/bash

# File test operators.
# Usage: ./03-file-test-operators.sh [file]    (default: config.yaml)

file="${1:-config.yaml}"

if [ ! -e "$file" ]
then
    echo "$file does not exist"
    exit 1
fi

if [ -f "$file" ]; then echo "-f: $file is a regular file"; fi
if [ -r "$file" ]; then echo "-r: $file is readable"; fi
if [ -w "$file" ]; then echo "-w: $file is writable"; fi
if [ -x "$file" ]; then echo "-x: $file is executable"; fi
if [ -s "$file" ]; then echo "-s: $file has a size greater than 0"; fi
if [ -u "$file" ]; then echo "-u: $file has the set-user-ID bit"; fi
if [ -g "$file" ]; then echo "-g: $file has the set-group-ID bit"; fi

exit 0
