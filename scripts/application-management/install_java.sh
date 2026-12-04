#!/bin/bash

# Update package repositories
echo "Updating package repositories..."
sudo apt update -y

# Install the latest available Java version
echo "Installing Java..."
sudo apt install default-jdk -y

# Check whether Java is installed
if ! command -v java &> /dev/null
then
    echo "ERROR: Java is not installed!"
    exit 1
fi

# Get the installed Java version
JAVA_VERSION=$(java -version 2>&1 | awk -F '"' '/version/ {print $2}')

# Extract the major Java version number
MAJOR_VERSION=$(echo "$JAVA_VERSION" | awk -F. '{if ($1 == "1") print $2; else print $1}')

echo "Installed Java version: $JAVA_VERSION"

# Check Java version conditions
if [ "$MAJOR_VERSION" -lt 11 ]
then
    echo "WARNING: An older Java version is installed."
    echo "Java version $MAJOR_VERSION is below version 11."
    echo "Installation is not successful for this exercise."

elif [ "$MAJOR_VERSION" -ge 11 ]
then
    echo "SUCCESS: Java version 11 or higher is installed!"
    echo "Java installation was successful."

else
    echo "ERROR: Unable to determine Java version."
    exit 1
fi

# Display Java version details
echo "Checking Java installation..."
java -version
