#!/bin/bash
# Level 8: Multi-File Searcher
# Finds which .log files contain the word you type
# Example: bash level8.sh ERROR
if [ "$#" -eq 0 ]; then
  echo "No word provided"
else
  grep -l "$1" logs/*.log
fi
