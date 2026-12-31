#!/bin/bash
# Level 3: Conditional Statements
# Checks if hero.txt exists in the Arena folder
if [ -f "Arena/hero.txt" ]; then
  echo "Hero found!"
else
  echo "Hero missing!"
fi
