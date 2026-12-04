#!/bin/bash

# Check Node.js and NPM
echo "Checking Node.js version..."
node -v || exit 1

echo "Checking NPM version..."
npm -v || exit 1

# Application configuration
APP_DIR="$HOME/node-app/package"
APP_PORT=3000
LOG_FILE="$APP_DIR/app.log"

# Check application directory
if [ ! -d "$APP_DIR" ]; then
    echo "ERROR: Application directory not found!"
    exit 1
fi

cd "$APP_DIR" || exit 1

# Start application if it is not already running
if ! curl -s "http://localhost:$APP_PORT" >/dev/null; then
    echo "Starting Node.js application..."

    export APP_ENV=dev
    export DB_USER=myuser
    export DB_PWD=mysecret

    nohup node server.js > "$LOG_FILE" 2>&1 &
    APP_PID=$!

    echo "Startup command executed. PID: $APP_PID"

    # Give the application time to start
    sleep 5
else
    echo "Application is already responding on port $APP_PORT."
fi

# Check whether the application responds
HTTP_STATUS=$(curl -s -o /dev/null -w "%{http_code}" \
    --max-time 5 "http://localhost:$APP_PORT")

if [ "$HTTP_STATUS" != "000" ]; then
    echo "SUCCESS: Node.js application is responding!"
    echo "HTTP status: $HTTP_STATUS"
else
    echo "ERROR: Application is not responding on port $APP_PORT."
    echo "Check the application log:"
    cat "$LOG_FILE"
    exit 1
fi

# Identify the Windows process listening on the configured port
echo ""
echo "Checking application port..."

PORT_INFO=$(netstat.exe -ano -p tcp | tr -d '\r' | \
    awk -v port=":$APP_PORT" '$2 ~ (port "$") && $4 == "LISTENING" {print $5}')

if [ -n "$PORT_INFO" ]; then
    echo "Application is listening on port $APP_PORT."
    echo "Process ID(s): $PORT_INFO"

    for PID in $PORT_INFO; do
        echo ""
        echo "Process details for PID $PID:"
        tasklist.exe /FI "PID eq $PID"
    done
else
    echo "WARNING: No listening process found on port $APP_PORT."
fi

echo ""
echo "Application status check completed."
