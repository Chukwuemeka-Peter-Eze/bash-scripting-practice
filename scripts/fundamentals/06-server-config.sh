#!/bin/bash

# Passing multiple arguments to a script.
# Usage: ./06-server-config.sh <config_dir> <user_group>

if [ $# -ne 2 ]
then
    echo "usage: $0 <config_dir> <user_group>"
    exit 1
fi

config_dir="$1"
user_group="$2"

if [ -d "$config_dir" ]
then
    echo "reading $config_dir directory contents"
    ls "$config_dir"
else
    echo "$config_dir directory not found, creating one"
    mkdir -p "$config_dir" || exit 1
    touch "$config_dir/config.sh"
fi

if [ "$user_group" == "pierre" ]
then
    echo "configure the server"
elif [ "$user_group" == "admin" ]
then
    echo "administer the server"
else
    echo "no permission to configure the server: wrong user group"
fi
