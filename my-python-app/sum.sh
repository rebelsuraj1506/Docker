#!/bin/bash
sum=0
# Use -o to print only matches and -E for extended regex
# The pattern [0-9]+ works on both BSD (macOS) and GNU (Linux)
for num in $(grep -oE '[0-9]+' "$1"); do
    sum=$((sum + num))
done
echo "The sum of all numbers is: $sum"

