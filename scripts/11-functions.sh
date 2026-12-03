#!/bin/bash

############################################################
# PART 1: MY OWN PRACTICE
############################################################

#functions
#Function enables me t break down the overall functionai of a script into smaller logical code blocks.
#functions helps us to clean up our scripts and group things together.

function score_sum {
    sum=0
    while true
    do
        read -p "enter a score " score

        #Note that the program will run indefinitelty. Hence to let the user end the program, we add the if statement below
        if [ "$score" == "q" ]
        then
            break
        fi
        sum=$(($sum+$score))
        echo "total score: $sum"
    done
}

#to execue a function, we call the name of the function
#score_sum


#passing parameters to functions.
function create_file() {
    file_name=$1
    is_shell_script=$2
    touch $file_name
    echo "file $file_name created"

    if [ "$is_shell_script" = true ]
    then
        chmod u+x $file_name
        echo "added execute permission"
    fi
}

create_file file.txt
create_file Python.py
create_file index.html
create_file myscript.sh true

#Note: 1. do not use tooman parameters. 2. a function should only doone thing


############################################################
# PART 2: ADDITIONAL EXAMPLES AND EXPLANATION
############################################################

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
