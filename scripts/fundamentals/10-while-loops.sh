#!/bin/bash

# While loop: keep a running total until the user enters q.
# Usage: ./10-while-loops.sh

sum=0

while true
do
    # "|| break" stops the loop if input ends (Ctrl+D)
    read -r -p "enter a score (q to quit): " score || break

    if [ "$score" == "q" ]
    then
        break
    fi

    if ! [[ "$score" =~ ^[0-9]+$ ]]
    then
        echo "please enter a whole number or q"
        continue
    fi

    # 10# reads values such as 08 as decimal, not octal
    sum=$((sum + 10#$score))
    echo "total score: $sum"
done

echo "final score: $sum"
