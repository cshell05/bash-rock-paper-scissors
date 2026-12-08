#!/bin/bash
# rps.sh - Rock, Paper, Scissors against the computer
# Make it executable with: chmod +x rps.sh
# Then run it with: ./rps.sh

# colors for the terminal (green = win, red = loss, yellow = tie)
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[0;33m'
RESET='\033[0m'

# keeping track of everything
wins=0
losses=0
ties=0
rounds=0
streak=0

# the computer gets a few things to say after each round
win_lines=("Okay, you got me. Enjoy it." "Lucky guess." "Don't get used to winning.")
lose_lines=("Too easy." "Better luck next time." "Is that the best you've got?")
tie_lines=("Same pick, huh. Let's go again." "A tie. Boring." "Fine, round two.")

# turns 1, 2, or 3 into a word so we can print it
name_of() {
    case $1 in
        1) echo "Rock" ;;
        2) echo "Paper" ;;
        3) echo "Scissors" ;;
    esac
}

print_menu() {
    echo
    echo "================================"
    echo "         BASH BATTLE"
    echo "================================"
    echo
    echo "Pick your weapon:"
    echo "1) Rock"
    echo "2) Paper"
    echo "3) Scissors"
    echo "Q) Quit"
    echo
}

print_stats() {
    local pct=0
    # can't divide by zero if they quit before playing anything
    if [ "$rounds" -gt 0 ]; then
        pct=$(( wins * 100 / rounds ))
    fi
    echo
    echo "Stats"
    echo "Games played: $rounds"
    echo "Wins:         $wins"
    echo "Losses:       $losses"
    echo "Ties:         $ties"
    echo "Win rate:     $pct%"
}

# welcome message, shown once at the start
echo "Welcome to Bash Battle! Think you can beat the computer?"

# main game loop: keeps going until the player quits (break)
while true; do
    # show the menu and get the player's choice
    print_menu
    read -p "Your choice: " answer

    # lowercase the answer so Q and q both work, then figure out what they picked
    case "${answer,,}" in
        1|r|rock)     me=1 ;;
        2|p|paper)    me=2 ;;
        3|s|scissors) me=3 ;;
        q|quit)       break ;;
        *)
            echo
            echo -e "${YELLOW}'$answer' isn't an option. Try 1, 2, 3, or Q.${RESET}"
            continue
            ;;
    esac

    # the computer picks its move
    # RANDOM gives a big random number. % 3 leaves 0, 1, or 2, and +1 makes it 1-3
    cpu=$(( RANDOM % 3 + 1 ))

    # show both choices (name_of is the function from the top)
    echo
    echo "You chose: $(name_of $me)"
    echo "Computer chose: $(name_of $cpu)"
    echo

    # count this round for the stats
    rounds=$(( rounds + 1 ))

    # stick both picks together (like "13") so one case can handle every matchup
    case "$me$cpu" in
        13|31) echo "Rock crushes scissors!" ;;
        21|12) echo "Paper covers rock!" ;;
        32|23) echo "Scissors cut paper!" ;;
        *)     echo "You both picked the same thing." ;;
    esac

    # pick a random line for the computer to say
    n=$(( RANDOM % 3 ))

    # decide who won and update the score
    # first check is a tie, then the three ways the player can win,
    # and anything left over means the computer won
    if [ "$me" -eq "$cpu" ]; then
        ties=$(( ties + 1 ))
        streak=0
        echo -e "${YELLOW}It's a tie.${RESET}"
        echo "Computer: \"${tie_lines[$n]}\""
    elif [ "$me" -eq 1 ] && [ "$cpu" -eq 3 ] ||
         [ "$me" -eq 2 ] && [ "$cpu" -eq 1 ] ||
         [ "$me" -eq 3 ] && [ "$cpu" -eq 2 ]; then
        wins=$(( wins + 1 ))
        streak=$(( streak + 1 ))
        echo -e "${GREEN}You win!${RESET}"
        echo "Computer: \"${win_lines[$n]}\""
        if [ "$streak" -ge 3 ]; then
            echo -e "${GREEN}$streak wins in a row. The terminal is getting nervous.${RESET}"
        fi
    else
        losses=$(( losses + 1 ))
        streak=0
        echo -e "${RED}You lose.${RESET}"
        echo "Computer: \"${lose_lines[$n]}\""
    fi

    # show the running score after every round
    echo
    echo "Score:"
    echo "You: $wins"
    echo "Computer: $losses"

    # ask if they want another round, and leave the loop if they say no
    echo
    read -p "Play again? (y/n): " again
    case "${again,,}" in
        n|no|q|quit) break ;;
    esac
done

# the loop is over, so show the final score, who won overall, and the stats
echo
echo "================================"
echo "          FINAL SCORE"
echo "================================"
echo "You: $wins"
echo "Computer: $losses"

if [ "$wins" -gt "$losses" ]; then
    echo -e "${GREEN}You beat the computer overall. Nice.${RESET}"
elif [ "$wins" -lt "$losses" ]; then
    echo -e "${RED}The computer got you this time.${RESET}"
else
    echo -e "${YELLOW}Dead even.${RESET}"
fi

print_stats
echo
echo "Thanks for playing!"
