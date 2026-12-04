#!/bin/bash

# Display processes belonging to the current user.

CURRENT_USER=$USER

echo "======================================"
echo "Checking processes for user: $CURRENT_USER"
echo "======================================"

ps aux | awk -v user="$CURRENT_USER" '$1 == user'

echo "======================================"
echo "Process check completed for $CURRENT_USER"
echo "======================================"
