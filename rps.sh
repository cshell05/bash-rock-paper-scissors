#!/bin/bash
# ------------------------------------------------------------
# rps.sh - Bash Battle: Rock, Paper, Scissors
# Play against the computer from the command line.
# Run with:  ./rps.sh   (after:  chmod +x rps.sh)
# ------------------------------------------------------------

# ---------- ANSI color codes (bonus: terminal style) ----------
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[0;33m'
NC='\033[0m'   # "No Color" - resets the terminal back to normal

# ---------- Score / statistics variables ----------
player_score=0     # rounds the player has won
computer_score=0   # rounds the computer has won
ties=0             # rounds that ended in a tie
games=0            # total rounds played
streak=0           # current consecutive player wins

# ---------- Trash talk (bonus) ----------
# Arrays holding several possible comments for each result
win_talk=("You got lucky. My CPU was distracted." "Enjoy it. It won't happen again." "Beginner's luck!")
lose_talk=("Too easy. Better luck next time, human." "My circuits are laughing at you." "Is that all you've got?")
tie_talk=("Great minds think alike... but mine is faster." "A tie? Boring. Let's go again." "We think the same. Spooky.")

# ---------- Function: turn a number (1-3) into a name ----------
# Usage: choice_name 1   -> prints "🪨 Rock"
choice_name() {
    case $1 in
        1) echo "🪨 Rock" ;;
        2) echo "📄 Paper" ;;
        3) echo "✂️  Scissors" ;;
    esac
}

# ---------- Function: show the menu ----------
show_menu() {
    echo
    echo "================================"
    echo "      🪨📄✂️ BASH BATTLE! ✂️📄🪨"
    echo "================================"
    echo
    echo "Choose your weapon!"
    echo
    echo "1) Rock"
    echo "2) Paper"
    echo "3) Scissors"
    echo "Q) Quit"
    echo
}

# ---------- Function: show statistics (bonus) ----------
show_stats() {
    local win_pct=0
    # Avoid dividing by zero if no games were played
    if [ "$games" -gt 0 ]; then
        win_pct=$(( player_score * 100 / games ))
    fi
    echo
    echo "📊 Statistics"
    echo "Total games: $games"
    echo "Wins:        $player_score"
    echo "Losses:      $computer_score"
    echo "Ties:        $ties"
    echo "Win %:       ${win_pct}%"
}

# ---------- Welcome message ----------
echo "Welcome to BASH BATTLE! Your terminal has challenged you to a duel..."

# ---------- Main game loop ----------
# Runs forever until the player chooses to quit (break)
while true; do
    show_menu
    read -p "Your choice: " input

    # Convert input to lowercase so "Q" and "q" both work (${var,,})
    # and translate the input into a number 1-3
    case "${input,,}" in
        1|r|rock)     player=1 ;;
        2|p|paper)    player=2 ;;
        3|s|scissors) player=3 ;;
        q|quit)
            break    # leave the while loop and show the final score
            ;;
        *)
            # Invalid input: don't crash, just ask again
            echo
            echo -e "${YELLOW}Oops! '$input' isn't a valid choice. Please enter 1, 2, 3, or Q.${NC}"
            continue   # jump back to the top of the loop
            ;;
    esac

    # Computer picks a random number from 1 to 3
    # $RANDOM is a built-in random number; % 3 gives 0-2; +1 shifts to 1-3
    computer=$(( RANDOM % 3 + 1 ))

    # Command substitution: capture the output of choice_name into variables
    player_name=$(choice_name "$player")
    computer_name=$(choice_name "$computer")

    echo
    echo "You chose: $player_name"
    echo "Computer chose: $computer_name"
    echo

    # Count this round
    games=$(( games + 1 ))

    # ----- Determine the winner -----
    # Combining both choices into one string like "13" lets a case
    # statement pick the matching message (player digit first).
    # Rock(1) beats Scissors(3), Paper(2) beats Rock(1), Scissors(3) beats Paper(2)
    case "$player$computer" in
        13|31) echo "💥 ROCK CRUSHES SCISSORS!" ;;
        21|12) echo "📰 PAPER COVERS ROCK!" ;;
        32|23) echo "✂️  SCISSORS CUT PAPER!" ;;
        *)     echo "🤝 GREAT MINDS THINK ALIKE!" ;;
    esac

    # Pick a random index for a trash-talk line (arrays have 3 items: 0-2)
    idx=$(( RANDOM % 3 ))

    if [ "$player" -eq "$computer" ]; then
        # Same choice = tie
        ties=$(( ties + 1 ))
        streak=0
        echo -e "${YELLOW}😐 IT'S A TIE!${NC}"
        echo "🤖 \"${tie_talk[$idx]}\""
    elif [ "$player" -eq 1 ] && [ "$computer" -eq 3 ] ||
         [ "$player" -eq 2 ] && [ "$computer" -eq 1 ] ||
         [ "$player" -eq 3 ] && [ "$computer" -eq 2 ]; then
        # Player's choice beats the computer's choice
        player_score=$(( player_score + 1 ))
        streak=$(( streak + 1 ))
        echo -e "${GREEN}🏆 YOU WIN!${NC}"
        echo "🤖 \"${win_talk[$idx]}\""
        # Win streak announcement (bonus)
        if [ "$streak" -ge 3 ]; then
            echo -e "${GREEN}🔥🔥🔥 ${streak}-WIN STREAK! THE TERMINAL FEARS YOU!${NC}"
        fi
    else
        # Otherwise the computer wins
        computer_score=$(( computer_score + 1 ))
        streak=0
        echo -e "${RED}💀 YOU LOSE!${NC}"
        echo "🤖 \"${lose_talk[$idx]}\""
    fi

    # Show the running score
    echo
    echo "Score:"
    echo "You: $player_score"
    echo "Computer: $computer_score"

    # Ask whether to keep playing
    echo
    read -p "Play again? (y/n): " again
    case "${again,,}" in
        n|no|q|quit) break ;;   # exit the loop
        *) ;;                    # anything else = keep playing
    esac
done

# ---------- Final score when the player quits ----------
echo
echo "================================"
echo "         FINAL SCORE"
echo "================================"
echo "You: $player_score"
echo "Computer: $computer_score"

if [ "$player_score" -gt "$computer_score" ]; then
    echo -e "${GREEN}🏆 You beat the computer overall. Well played!${NC}"
elif [ "$player_score" -lt "$computer_score" ]; then
    echo -e "${RED}🤖 The computer wins overall. Come back for revenge!${NC}"
else
    echo -e "${YELLOW}🤝 It's an overall tie.${NC}"
fi

show_stats
echo
echo "Thanks for playing BASH BATTLE! 👋"
