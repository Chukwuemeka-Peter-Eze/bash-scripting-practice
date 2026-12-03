#!/bin/bash
============================================================
       ========== Variables 1 ==========

file_name=config.yaml
echo "using file $file_name to configure something"
============================================================
       ========== Variables 2 ==========

config_files=(ls config)
echo "here are all configuration files: $config_files"
============================================================
       ========== If Else Statements 1 (Conditionals) ==========

if [ -d "pierre" ]
then
    echo "Reading pierre directory contents"
    config_files=$(ls pierre)
else
    echo "pierre directory not found, creating one"
    mkdir pierre
fi
============================================================
       ========== Basic Operators ==========

if [ -f "config.yaml" ] checks if it is a file
if [ -r "config.yaml" ] checks if it is readable
if [ -w "config.yaml" ] checks if it is writeable
if [ -x "config.yaml" ] checks if it is executeable
if [ -s "config.yaml" ] checks if the file is greater than 0
if [ -u "config.yaml" ] checks if user id is set on a file
if [ -g "config.yaml" ] checks if group id is set on a file

       ========== Number Comparison ==========
num_files=xx
if [ num_files -eq 10 ] checks if number of files is equal to 10
if [ num_files -lt 10 ] checks if number of files is less than 10
if [ num_files -gt 10 ] checks if number of files is greater than 10
if [ num_files -ge 10 ] checks if number of files is greater than equal to 10
if [ num_files -le 10 ] checks if number of files is less than eqaul to 10
if [ num_files -ne 10 ] checks if number of files is not equal to  10

       ========== String Comparison 1 ==========
user_group=xx
if [ user_group == "pierre" ]
then
    echo "configure the server"
elif [ user_group == "admin" ]
then
    echo "administer the server"
else
    echo "no permission to configure the server: wrong user group"
fi
============================================================
        ========== Passing arguments to a script ==========

== Positional Parameters ==
user_group=$1
if [ $user_group == "pierre" ]
then
    echo "configure the server"
elif [ $user_group == "admin" ]
then
    echo "administer the server"
else
    echo "no permission to configure the server: wrong user group"
fi

Nb: from outside(terminal), we can now call each of the parameters
./00-setup.sh admin
or
./00-setup.sh pierre

       ========== Passing Multipe parameters to a script ==========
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

from the terminal
./00-setup.sh setup-scripts admin
============================================================
       ========== Reading User Input ==========

echo "Reading user input"
read -p "Please enter your Username: " user_name
echo "thanks for your usernme $user_name"

then execute the above from the terminal without parameters
./00-setup.sh
============================================================
       ========== Positional Parameters ==========

#lists out the first parameter $1
echo "user $1"

from terminal 
./00-setup.sh admin pierre lilian john ann 

=====

#lists out the second parameter $2 onl
echo "user $2"

from terminal 
./00-setup.sh admin pierre lilian john ann 

=====

#Lists all parametrs $*
echo "all params $*"

from terminal 
./00-setup.sh admin pierre lilian john ann 

=====

#calls out the number of parameters $#
echo "number of params $#"

from terminal 
./00-setup.sh admin pierre lilian john ann 
============================================================
       ========== Shell Loops ==========

#Loops enable us to execute a sety of programs repeatedly
#Four types of Loops: For Loop, While Loop, Until Loop, Select Loop

echo "all params $*"
echo "number of params $#"

#For Loop
for param in $*
    do
        echo "$param"
    done

from terminal 
./00-setup.sh admin pierre lilian john ann 
=====

#Adding Conditionals to For Loop
for param in $*
    do
        if [ -d "$param" ]
        then
            echo "Executing scripts in the config folder"
        fi
            echo "$param"
    done

Execute for loop in the terminal:
./00-setup.sh Peter Chukwuemeka Eze DevOps Engineer e.t.c

#While Loop executes until certain conditions are met"
#While Loop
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

Execute while loop in the terminal:
./00-setup.sh
============================================================
       ========== Functions ==========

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
============================================================
