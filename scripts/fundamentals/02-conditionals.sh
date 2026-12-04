#!/bin/bash

# If / else: read a directory if it exists, otherwise create it.
# Usage: ./02-conditionals.sh

dir_name="pierre"

if [ -d "$dir_name" ]
then
    echo "reading $dir_name directory contents"
    ls "$dir_name"
else
    echo "$dir_name directory not found, creating one"
    mkdir "$dir_name"
fi
