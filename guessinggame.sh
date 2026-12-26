#!/usr/bin/env bash
# Guess how many files are in the current directory.

# Count regular, non-hidden files (directories are not counted).
function count_files {
  find . -maxdepth 1 -type f ! -name '.*' | wc -l
}

# Ask for a guess and store it in the variable "guess".
function ask_guess {
  echo "Enter your guess:"
  if ! read -r guess
  then
    echo "No more input, goodbye."
    exit 1
  fi
}

answer=$(count_files)
echo "Welcome to the guessing game!"
echo "How many files are in the current directory?"
ask_guess

while [[ ! $guess =~ ^[0-9]+$ ]] || [[ 10#$guess -ne $answer ]]
do
  if [[ ! $guess =~ ^[0-9]+$ ]]
  then
    echo "Please enter a whole number."
  elif [[ 10#$guess -lt $answer ]]
  then
    echo "Your guess is too low. Try again!"
  else
    echo "Your guess is too high. Try again!"
  fi
  ask_guess
done

echo "Congratulations! You guessed correctly."
