#!/bin/bash
# Level 3: Conditional Statements
# Checks if hero.txt exists in the Arena folder
# Write your code here
if [ -f "Arena/hero.txt" ]; then
echo "Hero found!"
elif [ ! -f "Arena/hero.txt" ]; then
echo "Hero missing!"
fi