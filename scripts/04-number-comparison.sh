#!/bin/bash

############################################################
# PART 1: MY OWN PRACTICE
############################################################

# ========== Number Comparison ==========
num_files=xx
# if [ num_files -eq 10 ] checks if number of files is equal to 10
# if [ num_files -lt 10 ] checks if number of files is less than 10
# if [ num_files -gt 10 ] checks if number of files is greater than 10
# if [ num_files -ge 10 ] checks if number of files is greater than equal to 10
# if [ num_files -le 10 ] checks if number of files is less than eqaul to 10
# if [ num_files -ne 10 ] checks if number of files is not equal to  10


############################################################
# PART 2: ADDITIONAL EXAMPLES AND EXPLANATION
############################################################

# Number comparison operators.
# Usage: ./04-number-comparison.sh [number]    (default: 10)

num_files="${1:-10}"

if ! [[ "$num_files" =~ ^[0-9]+$ ]]
then
    echo "please provide a whole number"
    exit 1
fi

echo "number of files: $num_files"

if [ "$num_files" -eq 10 ]; then echo "-eq: equal to 10"; fi
if [ "$num_files" -ne 10 ]; then echo "-ne: not equal to 10"; fi
if [ "$num_files" -lt 10 ]; then echo "-lt: less than 10"; fi
if [ "$num_files" -le 10 ]; then echo "-le: less than or equal to 10"; fi
if [ "$num_files" -gt 10 ]; then echo "-gt: greater than 10"; fi
if [ "$num_files" -ge 10 ]; then echo "-ge: greater than or equal to 10"; fi

exit 0
