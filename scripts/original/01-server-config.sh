#!/bin/bash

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
