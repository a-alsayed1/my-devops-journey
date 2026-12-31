#!/bin/bash
# Level 5: The Boss Battle

# 1. Make the Archive and Battlefield folders
mkdir -p Archive
mkdir -p Battlefield
cd Battlefield
# 2. Make the three files inside it
touch knight.txt
touch sorcerer.txt
touch rogue.txt
# 3. If knight.txt exists, move it to Archive
if [ -f "knight.txt" ]; then
  mv knight.txt ../Archive
fi
# 4. List both folders
ls -l
ls ../Archive
