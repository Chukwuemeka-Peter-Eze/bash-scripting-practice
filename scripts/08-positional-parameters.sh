#!/bin/bash

############################################################
# PART 1: MY OWN PRACTICE
############################################################

# ========== Passing arguments to a script ==========

# == Positional Parameters ==
user_group=$1
if [ $user_group == "pierre" ]
then
    echo "configure the server"
elif [ $user_group == "admin" ]
then
    echo "administer the server"
else
    echo "no permission to configure the server: wrong user group"
fi

# Nb: from outside(terminal), we can now call each of the parameters
# ./00-setup.sh admin
# or
# ./00-setup.sh pierre

# --- From my 03-positional-parameters.sh ---

#lists out the first parameter $1
echo "user $1"

#lists out the second parameter $2
echo "user $2"

#Lists all parametrs $*
echo "all params $*"

#calls out the number of parameters $#
echo "number of params $#"


############################################################
# PART 2: ADDITIONAL EXAMPLES AND EXPLANATION
############################################################

# Positional parameters.
# Usage: ./08-positional-parameters.sh admin pierre lilian john ann

# $1 is the first argument, $2 is the second
echo "first user: $1"
echo "second user: $2"

# $* is all arguments
echo "all params: $*"

# $# is the number of arguments
echo "number of params: $#"
