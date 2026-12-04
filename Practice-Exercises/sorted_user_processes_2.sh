#!/bin/bash

# Get the current logged-in user
CURRENT_USER=$USER

echo "=========================================="
echo "       USER PROCESS MONITOR"
echo "=========================================="

# Ask the user how to sort the processes
echo "Choose how you want to sort the processes:"
echo "1. Sort by CPU consumption"
echo "2. Sort by Memory consumption"

read -p "Enter your choice (1 or 2): " CHOICE

# Ask how many processes to display
read -p "How many processes do you want to display? " NUMBER

# Validate the number entered
if ! [[ "$NUMBER" =~ ^[0-9]+$ ]] || [ "$NUMBER" -lt 1 ]
then
    echo "Invalid number! Please enter a positive integer."
    exit 1
fi

echo ""
echo "Processes running for user: $CURRENT_USER"
echo "=========================================="

# Check the user's sorting preference
case $CHOICE in

    1)
        echo "Displaying the top $NUMBER processes sorted by CPU consumption..."
        ps aux | awk -v user="$CURRENT_USER" '$1 == user' | sort -k3 -nr | head -n "$NUMBER"
        ;;

    2)
        echo "Displaying the top $NUMBER processes sorted by Memory consumption..."
        ps aux | awk -v user="$CURRENT_USER" '$1 == user' | sort -k4 -nr | head -n "$NUMBER"
        ;;

    *)
        echo "Invalid choice! Please enter 1 or 2."
        exit 1
        ;;

esac

echo ""
echo "=========================================="
echo "Process monitoring completed!"
echo "=========================================="
