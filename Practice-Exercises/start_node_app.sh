
#!/bin/bash

set -e

echo "=========================================="
echo "       NODE.JS APPLICATION SETUP"
echo "=========================================="

# Step 1: Check Node.js installation
echo "Checking Node.js version..."
node -v

# Step 2: Check NPM installation
echo "Checking NPM version..."
npm -v

# Step 3: Create application directory
mkdir -p ~/node-app
cd ~/node-app

# Step 4: Download application artifact
echo "Downloading Node.js application..."

curl -fLO https://node-envvars-artifact.s3.eu-west-2.amazonaws.com/bootcamp-node-envvars-project-1.0.0.tgz

# Step 5: Extract application files
echo "Extracting application..."
tar -xzf bootcamp-node-envvars-project-1.0.0.tgz

# Step 6: Find application directory
APP_DIR=$(find . -type f -name "server.js" -printf '%h\n' | head -n 1)

if [ -z "$APP_DIR" ]; then
    echo "ERROR: Application directory not found!"
    exit 1
fi

# Step 7: Set environment variables
export APP_ENV=dev
export DB_USER=myuser
export DB_PWD=mysecret

# Step 8: Enter application directory
cd "$APP_DIR"

# Step 9: Install dependencies
echo "Installing application dependencies..."
npm install

# Step 10: Start application in background
echo "Starting Node.js application..."

nohup node server.js > app.log 2>&1 &

APP_PID=$!

echo "=========================================="
echo "Application startup command executed!"
echo "Application PID: $APP_PID"
echo "Application directory: $(pwd)"
echo "Application logs: $(pwd)/app.log"
echo "=========================================="
