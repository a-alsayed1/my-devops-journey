#!/bin/bash
# Level 6: Argument Parsing
# Prints the number of lines in a file
# If no file name was given, say so
if [ "$#" -eq 0 ]; then
  echo "No file provided"
else
  # Otherwise, count the lines in the file
  wc -l "$1"
fi
