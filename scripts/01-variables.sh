#!/bin/bash

############################################################
# PART 1: MY OWN PRACTICE
############################################################

# ========== Variables 1 ==========

file_name=config.yaml
echo "using file $file_name to configure something"
# ============================================================
# ========== Variables 2 ==========

config_files=(ls config)
echo "here are all configuration files: $config_files"
# ============================================================


############################################################
# PART 2: ADDITIONAL EXAMPLES AND EXPLANATION
############################################################

# Variables: storing plain values and command output.
# Usage: ./01-variables.sh

# A simple variable (no spaces around =)
file_name="config.yaml"
echo "using file $file_name to configure something"

# Command substitution: $(...) stores the OUTPUT of a command
config_dir="config"
if [ -d "$config_dir" ]
then
    config_files=$(ls "$config_dir")
    echo "here are all configuration files: $config_files"
else
    echo "no '$config_dir' directory here, so there are no files to list"
fi
