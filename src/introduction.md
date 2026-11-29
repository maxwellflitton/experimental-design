# The New Piece

<!-- AUTHOR DRAFT: edit freely. -->

Imagine a new piece is added to the chessboard.

Two responses are easy. One player uses the new piece on every turn. Another
refuses to touch it and treats the refusal as depth. Neither has done any work.
A strong player asks a harder question: what position makes this piece
powerful, and what do I have to set up to get there?

Coding with LLMs is the same. "Always" and "never" are both ways of avoiding
the question. The skill is reading the board: knowing which conditions make a
move sound, arranging the code so those conditions hold, watching for the
signal, and then acting.

This is a guide to that skill. It is a design approach that uses LLM agents,
not a philosophy about agents. The claims are narrow on purpose. Each move
comes with the position it needs, the signal that says when to play it, and
the places it fails.

## How this book is laid out

- **Concepts** are the ideas several moves lean on. Moves link back to them
  instead of re-explaining.
- **Moves** are specific plays. Each one is told through a real piece of work:
  what was known at each step, what was done, and what it cost.
- **Traps** are lines that look good and lose. Each trap is the failure case
  of a move.

## The experimental part

Design decisions used to be made early, on thin evidence, because changing
them later was too expensive. When the cost of generating and regenerating
code drops, you can run the experiment first and decide from what you see.
That is the thread through every page here.
