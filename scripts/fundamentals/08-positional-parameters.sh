#!/bin/bash

# Positional parameters.
# Usage: ./08-positional-parameters.sh admin pierre lilian john ann

# $1 is the first argument, $2 is the second
echo "first user: $1"
echo "second user: $2"

# $* is all arguments
echo "all params: $*"

# $# is the number of arguments
echo "number of params: $#"
