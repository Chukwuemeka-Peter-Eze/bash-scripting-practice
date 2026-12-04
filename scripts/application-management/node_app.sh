#!/bin/bash

# --------------------------------
# Node Application Configuration
# --------------------------------

APP_DIR="$HOME/node-app/package"
APP_PORT=3000

APP_ENV=dev
DB_USER=myuser
DB_PWD=mysecret

# --------------------------------
# Accept Log Directory Parameter
# --------------------------------

LOG_DIRECTORY="$1"

# Check whether the user provided a directory
if [ -z "$LOG_DIRECTORY" ]; then
    echo "Error: Please provide a log directory."
    echo "Usage: $0 <log_directory>"
    exit 1
fi

# --------------------------------
# Check and Create Log Directory
# --------------------------------

if [ -e "$LOG_DIRECTORY" ] && [ ! -d "$LOG_DIRECTORY" ]; then
    echo "Error: $LOG_DIRECTORY exists but is not a directory."
    exit 1
fi

if [ ! -d "$LOG_DIRECTORY" ]; then
    echo "Log directory does not exist. Creating it..."
    mkdir -p "$LOG_DIRECTORY"
fi

# --------------------------------
# Set Absolute LOG_DIR Path
# --------------------------------

LOG_DIR="$(cd "$LOG_DIRECTORY" && pwd -P)"

export APP_ENV
export DB_USER
export DB_PWD
export LOG_DIR

echo "Successfully set the following environment variables:"
echo "APP_ENV - $APP_ENV"
echo "DB_USER - $DB_USER"
echo "DB_PWD - [hidden]"

echo "Successfully set LOG_DIR environment variable."
echo "Writing logs into $LOG_DIR"

# --------------------------------
# Start Node Application
# --------------------------------

cd "$APP_DIR" || exit 1

echo "Starting Node application..."

node server.js
