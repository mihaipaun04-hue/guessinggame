#!/usr/bin/env bash
# File: guessinggame.sh

get_file_count() {
    ls | wc -l
}

play_game() {
    local file_count
    file_count=$(get_file_count)

    echo "How many files are in the current directory?"

    while true
    do
        read -p "Guess: " guess

        if [[ $guess -lt $file_count ]]
        then
            echo "Too low! Try again."
        elif [[ $guess -gt $file_count ]]
        then
            echo "Too high! Try again."
        else
            echo "Correct! Congratulations!"
            break
        fi
    done
}

play_game
