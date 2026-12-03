#!/bin/bash

############################################################
# PART 1: MY OWN PRACTICE
############################################################

#Loops enable us to execute a sety of programs repeatedly
#Four types of Loops: For Loop, While Loop, Until Loop, Select Loop

echo "all params $*"
echo "number of params $#"

#For Loop
for param in $*
    do
        echo "$param"
    done

#Adding Conditionals to For Loop
for param in $*
    do
        if [ -d "$param" ]
        then
            echo "Executing scripts in the config folder"
        fi
            echo "$param"
    done

#Execute for loop in the terminal: ./setup-4.sh Peter Chukwuemeka Eze DevOps Engineer e.t.c


############################################################
# PART 2: ADDITIONAL EXAMPLES AND EXPLANATION
############################################################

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
