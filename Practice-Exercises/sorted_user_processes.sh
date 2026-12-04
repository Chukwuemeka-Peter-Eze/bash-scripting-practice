#!/bin/bash

# Get the current logged-in user
CURRENT_USER=$USER

echo "=========================================="
echo " USER PROCESS MONITOR"
echo "=========================================="

# Ask the user how to sort the processes
echo "Choose how you want to sort the processes:"
echo "1. Sort by CPU consumption"
echo "2. Sort by Memory consumption"

read -p "Enter your choice (1 or 2): " CHOICE

echo ""
echo "Processes running for user: $CURRENT_USER"
echo "=========================================="

# Check user's sorting preference
case $CHOICE in

    1)
        echo "Sorting processes by CPU consumption..."
        ps aux | awk -v user="$CURRENT_USER" '$1 == user' | sort -k3 -nr
        ;;

    2)
        echo "Sorting processes by Memory consumption..."
        ps aux | awk -v user="$CURRENT_USER" '$1 == user' | sort -k4 -nr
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
