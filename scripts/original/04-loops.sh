#!/bin/bash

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
