# Bash Battle: Rock, Paper, Scissors

This is my Rock, Paper, Scissors game for the Bash assignment. You play against the computer in the terminal.

## How to run it

Make the script executable, then run it:

    chmod +x rps.sh
    ./rps.sh

Type 1 for rock, 2 for paper, 3 for scissors, or Q to quit. Typing r, p, s or the full word also works. After each round it asks if you want to play again.

## What it does

- Welcomes you and shows a menu
- Computer picks randomly using $RANDOM
- Shows both choices and who won
- Keeps score across rounds
- If you type something invalid it just asks again instead of crashing
- Shows your final score when you quit

## Bonus stuff I added

- Colors: green for a win, red for a loss, yellow for a tie
- The computer trash talks you, with a different line depending on the result
- Win streak message if you win 3 in a row
- Stats at the end (games played, wins, losses, ties, win percentage)

## What I learned

The biggest thing I took from this was how much a case statement can simplify things. My first idea for figuring out the winner was a long chain of if/elif checks, but joining the two choices into one string like 13 (player rock, computer scissors) let me match every combination in a few lines. I also got a better feel for how $RANDOM works. It gives a huge number, so % 3 + 1 is what squeezes it down to 1, 2 or 3. And handling bad input with a catch-all *) plus continue made the game a lot harder to break.
