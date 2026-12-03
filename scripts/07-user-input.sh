#!/bin/bash

############################################################
# PART 1: MY OWN PRACTICE
############################################################

# ========== Reading User Input ==========

echo "Reading user input"
read -p "Please enter your Username: " user_name
echo "thanks for your usernme $user_name"

# then execute the above from the terminal without parameters
# ./00-setup.sh
# ============================================================

# --- From my 02-user-input.sh ---

#Reading user input

echo "reading user input"

read -p "please enter your password: " user_pwd

echo "thanks for your password: $user_pwd"

# This script captures input with read -p, which echoes the value to
# the terminal. That is acceptable here since the goal was practicing
# basic input handling, but it is not how credentials should be handled
# in production. For sensitive input, use read -s so the value is not
# displayed, and avoid printing captured secrets back to the user at all.


############################################################
# PART 2: ADDITIONAL EXAMPLES AND EXPLANATION
############################################################

# Reading user input.
# Usage: ./07-user-input.sh

echo "reading user input"

read -r -p "Please enter your username: " user_name
echo "thanks for your username: $user_name"

# -s hides what is typed. Never print a password back to the screen.
read -r -s -p "Please enter your password: " user_pwd
echo
echo "password received (${#user_pwd} characters)"
