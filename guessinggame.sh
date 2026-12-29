cat << 'EOF' > guessinggame.sh
#!/usr/bin/env bash

function count_files {
    local count
    count=$(ls -1 | wc -l)
    echo "$count"
}

target=$(count_files)
guess=-1

echo "Welcome to the Guessing Game!"
echo "How many files are in the current directory?"

while [[ "$guess" -ne "$target" ]]; do
    read -r -p "Enter your guess: " guess

    if ! [[ "$guess" =~ ^[0-9]+$ ]]; then
        echo "Please enter a valid non-negative integer."
    elif [[ "$guess" -lt "$target" ]]; then
        echo "Your guess is too low. Try again."
    elif [[ "$guess" -gt "$target" ]]; then
        echo "Your guess is too high. Try again."
    else
        echo "Congratulations! Your guess ($target) is correct."
    fi
done
EOF

printf 'README.md: guessinggame.sh\n\techo "# Guessing Game Project" > README.md\n\techo "" >> README.md\n\techo "- Generated on: $$(date)" >> README.md\n\techo "- Lines of code in guessinggame.sh: $$(wc -l < guessinggame.sh)" >> README.md\n' > makefile

make
ls -la
