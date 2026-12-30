#!/bin/bash
# Level 2: Variables and Loops
# Prints the numbers 1 to 10, one per line
count=1
# Write your loop here
while [ "$count" -le 10 ]; do 
echo "$count"
count=$((count + 1))
done