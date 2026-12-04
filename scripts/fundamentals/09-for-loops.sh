#!/bin/bash

# For loops, alone and combined with a conditional.
# Usage: ./09-for-loops.sh Peter Chukwuemeka Eze DevOps Engineer
#
# Bash loop types: for, while, until, select

echo "all params: $*"
echo "number of params: $#"

# "$@" keeps each argument whole, even if it contains spaces
echo "--- basic for loop ---"
for param in "$@"
do
    echo "$param"
done

echo "--- for loop with a conditional ---"
for param in "$@"
do
    if [ -d "$param" ]
    then
        echo "$param is a directory"
    else
        echo "$param is not a directory"
    fi
done
