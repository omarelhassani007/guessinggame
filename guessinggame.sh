#!/bin/bash

# Count files in the current directory
function countFiles {
    find . -maxdepth 1 -type f | wc -l
}

nbFiles=$(countFiles)

echo "Welcome to the guessing game"
echo "How many files are in the current directory?"

# Repeat until the answer is correct
while true
do
    echo "Enter your guess:"
    read guess

    # Check the answer
    if [ "$guess" -lt "$nbFiles" ]
    then
        echo "Too low, try again"
    elif [ "$guess" -gt "$nbFiles" ]
    then
        echo "Too high, try again"
    elif [ "$guess" -eq "$nbFiles" ]
    then
        echo "Congratulations, correct answer!"
        break
    fi
done