# Introduction to Python: Hangman Game

## Project Objective

This project was completed as part of a course assignment to build a fully functional Hangman word-guessing game using core Python programming concepts. The goal is to apply fundamental control flow, string manipulation, and user interaction principles to develop an end-to-end interactive console application.

## Project Overview

As a Python programming student, the task involves designing and implementing a Hangman game where:

- A secret word is randomly selected from a word bank
- The player guesses letters one at a time within a limited number of attempts
- The game tracks correct and incorrect guesses, reveals matched letters, and ends with a win or loss condition

## Notebook / File

- **File:** `Hangman_Problem_last__1_.ipynb`
- **Language:** Python
- **Type:** Interactive Jupyter Notebook

## Tasks Completed

### Task 1: Word Selection

- Defined a word bank (list of strings) from which a random word is selected using the `random` module
- Stored the secret word as a list of characters for easier manipulation

### Task 2: Game State Management

- Initialized the display state as a list of underscores (`_`) matching the word length
- Maintained a set of already-guessed letters to prevent duplicate entries
- Tracked the number of remaining attempts (lives)

### Task 3: Game Loop Implementation

- Built a `while` loop to keep the game running until the word is guessed or lives are exhausted
- Displayed the current guessed state and remaining lives at each turn
- Prompted the user for a single letter guess with input validation (non-empty, single character, not already guessed)

### Task 4: Guess Processing Logic

- Checked if the guessed letter exists in the secret word
- Revealed all matching positions in the display state on a correct guess
- Decremented lives on an incorrect guess with feedback to the player
- Displayed a progressive ASCII hangman figure tracking incorrect guesses

### Task 5: Win / Loss Detection

- Detected a win condition when all underscores are replaced with letters
- Detected a loss condition when lives reach zero
- Printed appropriate end-game messages revealing the secret word on loss

## Deliverables

- `Hangman_Problem_last__1_.ipynb` — A Jupyter Notebook containing the complete, executable Hangman game implementation

## Skills Demonstrated

- Core Python control flow (`while` loops, `if/elif/else` conditionals)
- String and list manipulation
- `random` module usage for word selection
- User input handling and input validation
- Function decomposition for modular, readable code
- ASCII art integration for visual game feedback
