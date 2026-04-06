#!/usr/bin/env bash

# Function to count files
count_files() {
  echo $(ls -1 | wc -l)
}

actual=$(count_files)

echo "Guess how many files are in the current directory:"

guess=-1

while [[ $guess -ne $actual ]]
do
  read guess

  if [[ $guess -lt $actual ]]
  then
    echo "Too low. Try again:"
  elif [[ $guess -gt $actual ]]
  then
    echo "Too high. Try again:"
  else
    echo "Congratulations! You guessed correctly!"
  fi
done