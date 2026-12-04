#!/bin/bash

# Getting results back from functions.
# Usage: ./12-function-return-values.sh

# 1. return sets an exit status, which can only be 0-255
function sum_status() {
    return $(($1 + $2))
}

sum_status 2 10
result=$?    # $? holds the status of the last command
echo "sum of 2 and 10 is $result"

# 2. For real values, echo the result and capture it with $(...)
function sum() {
    echo $(($1 + $2))
}

total=$(sum 200 100)
echo "sum of 200 and 100 is $total"
