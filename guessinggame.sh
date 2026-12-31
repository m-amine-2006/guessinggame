#!/usr/bin/env bash

# Function to count regular files in the current directory
count_files() {
    find . -maxdepth 1 -type f | wc -l
}

# Get the actual number of files
actual_files=$(count_files)
echo "The game is starting..."
# Display the welcome message
echo "Welcome to the Guessing Game!"
echo "How many files are in the current directory?"

# Repeat until the correct answer is found
while true; do
    read -r -p "Enter your guess: " guess

    # Validate the user's input
    if ! [[ "$guess" =~ ^[0-9]+$ ]]; then
        echo "Please enter a valid positive number."

    # Check if the guess is too low
    elif [ "$guess" -lt "$actual_files" ]; then
        echo "Your guess is too low. Try again!"

    # Check if the guess is too high
    elif [ "$guess" -gt "$actual_files" ]; then
        echo "Your guess is too high. Try again!"

    # The guess is correct
    else
        echo "Congratulations! You guessed the correct number of files!"
        break
    fi
done

echo "Thank you for playing!"

