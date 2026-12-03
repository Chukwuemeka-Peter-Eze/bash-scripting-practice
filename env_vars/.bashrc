# Environment Variables Practice
# --------------------------------
# Load into the current shell with:  source env_vars/.bashrc

# Simple shell variable, local to this shell only, not passed to child processes
project_name="bash-scripting-practice"

# Exported variable, available to any child process spawned from this shell
export APP_ENV="development"

# Numeric value, useful for practicing arithmetic and conditionals on env vars
export MAX_RETRIES=5

# Path style variable, prepended to PATH so custom scripts can be run by name
export CUSTOM_BIN="$HOME/scripts/bin"
export PATH="$CUSTOM_BIN:$PATH"

# Boolean style flag, bash has no native boolean type so the convention here is true/false as strings
export DEBUG_MODE=false

# Variable that references another variable, demonstrates expansion order
export LOG_DIR="$HOME/logs/$APP_ENV"

# Read only variable, cannot be reassigned later in the same shell session
readonly BUILD_VERSION="1.0.0"

# Array variable, holds multiple related values under one name
SERVERS=("server1" "server2" "server3")

# Database information (placeholder values only, never commit real credentials)
export DB_USERNAME="example_user"
export DB_PASSWORD="change_me"
export DB_NAME="mdby"
