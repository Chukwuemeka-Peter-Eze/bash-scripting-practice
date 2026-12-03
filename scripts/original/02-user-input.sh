#!/bin/bash

#Reading user input

echo "reading user input"

read -p "please enter your password: " user_pwd

echo "thanks for your password: $user_pwd"

# This script captures input with read -p, which echoes the value to
# the terminal. That is acceptable here since the goal was practicing
# basic input handling, but it is not how credentials should be handled
# in production. For sensitive input, use read -s so the value is not
# displayed, and avoid printing captured secrets back to the user at all.
