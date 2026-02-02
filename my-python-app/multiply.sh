#!/bin/bash
mul=1
# Use -o to print only matches and -E for extended regex
# The pattern [0-9]+ works on both BSD (macOS) and GNU (Linux)
for num in $(grep -oE '[0-9]+' "$1"); do
    mul=$((mul * num))
done
echo "The sum of all numbers is: $mul"


