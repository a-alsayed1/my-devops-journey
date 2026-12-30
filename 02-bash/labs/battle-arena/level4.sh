#!/bin/bash
# Level 4: File Manipulation
# Copies all .txt files from Arena to Backup

# Make the Backup folder
mkdir -p Backup

# Copy the .txt files into it
cp Arena/*.txt Backup