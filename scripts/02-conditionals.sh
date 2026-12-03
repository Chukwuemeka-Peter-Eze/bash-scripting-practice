#!/bin/bash

############################################################
# PART 1: MY OWN PRACTICE
############################################################

# ========== If Else Statements 1 (Conditionals) ==========

if [ -d "pierre" ]
then
    echo "Reading pierre directory contents"
    config_files=$(ls pierre)
else
    echo "pierre directory not found, creating one"
    mkdir pierre
fi
# ============================================================


############################################################
# PART 2: ADDITIONAL EXAMPLES AND EXPLANATION
############################################################

# If / else: read a directory if it exists, otherwise create it.
# Usage: ./02-conditionals.sh

dir_name="pierre"

if [ -d "$dir_name" ]
then
    echo "reading $dir_name directory contents"
    ls "$dir_name"
else
    echo "$dir_name directory not found, creating one"
    mkdir "$dir_name"
fi
