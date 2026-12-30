#!/bin/bash
echo "What is your name"
read name
if [ -z "$name" ]; then
  echo "Invalid name"
else
  echo "Hello $name"
fi
