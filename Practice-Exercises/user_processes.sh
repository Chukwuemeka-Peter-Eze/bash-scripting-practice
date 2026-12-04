
#!/bin/bash

# Get the current logged-in user
CURRENT_USER=$USER

echo "======================================"
echo "Checking processes for user: $CURRENT_USER"
echo "======================================"

# Display all processes belonging to the current user
ps aux | grep "^$CURRENT_USER"

echo "======================================"
echo "Process check completed for $CURRENT_USER"
echo "======================================"
