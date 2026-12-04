#!/bin/bash

# String comparison with if / elif / else.
# Usage: ./05-string-comparison.sh [user_group]    (default: guest)

user_group="${1:-guest}"

if [ "$user_group" == "pierre" ]
then
    echo "configure the server"
elif [ "$user_group" == "admin" ]
then
    echo "administer the server"
else
    echo "no permission to configure the server: wrong user group"
fi
