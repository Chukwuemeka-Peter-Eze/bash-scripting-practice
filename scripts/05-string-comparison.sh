#!/bin/bash

############################################################
# PART 1: MY OWN PRACTICE
############################################################

# ========== String Comparison 1 ==========
user_group=xx
if [ user_group == "pierre" ]
then
    echo "configure the server"
elif [ user_group == "admin" ]
then
    echo "administer the server"
else
    echo "no permission to configure the server: wrong user group"
fi
# ============================================================


############################################################
# PART 2: ADDITIONAL EXAMPLES AND EXPLANATION
############################################################

# String comparison with if / elif / else.
# Usage: ./05-string-comparison.sh [user_group]    (default: guest)

user_group="${1:-guest}"

if [ "$user_group" == "pierre" ]
then
    echo "configure the server"
elif [ "$user_group" == "admin" ]
then
    echo "administer the server"
else
    echo "no permission to configure the server: wrong user group"
fi
