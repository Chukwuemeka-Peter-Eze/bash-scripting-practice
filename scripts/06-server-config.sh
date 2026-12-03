#!/bin/bash

############################################################
# PART 1: MY OWN PRACTICE
############################################################

# ========== Passing Multipe parameters to a script ==========
config_dir=$1
if [ -d "$config_dir" ]
then
    echo "Reading pierre directory contents"
    config_files=$(ls "$config_dir")
else
    echo "pierre directory not found, creating one"
    mkdir "$config_dir"
    touch "$config_dir/config.sh"
fi

user_group=$2
if [ $user_group == "pierre" ]
then
    echo "configure the server"
elif [ $user_group == "admin" ]
then
    echo "administer the server"
else
    echo "no permission to configure the server: wrong user group"
fi

# from the terminal
# ./00-setup.sh setup-scripts admin
# ============================================================

# --- From my 01-server-config.sh ---

# echo "set up and configure server"

file_name=config.yaml

config_dir=$1
if [ -d "$config_dir" ]
then
    echo "reading config directory contents"
    config_files=$(ls "$config_dir" )
else
    echo "config dir not found, creting one"
    mkdir "$config_dir"
    touch "$config_dir/config.sh"
fi

user_group=$1

if [ "$user_group" == "pierre" ]
then
    echo "configure the server"
elif [ "$user_group" == "admin" ]
then
    echo "administer the server"
else
    echo "no permission to configure the server, wrong user_group"
fi


# echo "using file $file_name to configure something"
# echo "here are all configuraion files $config_files"


############################################################
# PART 2: ADDITIONAL EXAMPLES AND EXPLANATION
############################################################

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
