#!/bin/bash

# Reading user input.
# Usage: ./07-user-input.sh

echo "reading user input"

read -r -p "Please enter your username: " user_name
echo "thanks for your username: $user_name"

# -s hides what is typed. Never print a password back to the screen.
read -r -s -p "Please enter your password: " user_pwd
echo
echo "password received (${#user_pwd} characters)"
