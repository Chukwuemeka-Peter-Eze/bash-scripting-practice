#!/bin/bash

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

#to return values from functions
    return

function sum() {
    total=$(($1+$2))
    return $total
}

sum 2 10
result=$?
#note $? returns result of previous execution
echo "sum of 2 and 10 is $result"
