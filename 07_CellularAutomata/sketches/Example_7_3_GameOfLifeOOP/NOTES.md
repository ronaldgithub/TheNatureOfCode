# Example 7.3: Game of Life OOP

Book: *The Nature of Code* (1st ed.), Chapter 7 Cellular Automata, 7.8 (CellularAutomata.pdf, pages 27-29).
Files: [Example_7_3_GameOfLifeOOP.pde](Example_7_3_GameOfLifeOOP.pde) (main), [GOL.pde](GOL.pde) (class), [Cell.pde](Cell.pde) (class).

```powershell
Invoke-Sketch 07_CellularAutomata\sketches\Example_7_3_GameOfLifeOOP
```

## What it does

It's the same Game of Life as Example 7.2, but now the colors show what **changed**:

- **blue**: just born (dead last generation, alive now)
- **black**: alive, and was alive before
- **red**: just died (alive last generation, dead now)
- **white**: dead, and was dead before

At the start the screen is a mess of blue and red. As the board settles, still lifes turn black, and blinkers flash blue and red at their ends. Click to start over.

(The book shows Cell's `display()` and the generate loop; the rest follows the web version.)

## Why make a cell an object?

So far a cell was only a number, 0 or 1. That works because a cell is so simple. But many CA ideas need cells that know more:

- remember their last ten states (history),
- have a color, an age, a location that changes,
- move around and change neighbors from frame to frame.

With a `Cell` class, you can add properties like these without changing the structure of the code. You go from `int[][] board` to `Cell[][] board`.

## The code step by step

### The Cell class

```java
float x, y;     // location
float w;        // size
int state;      // current state
int previous;   // state in the previous generation
```

A cell knows where it is and how big it is, so it can draw itself.

### One array, two states

In 7.2 we needed **two arrays** (`board` and `next`) so we wouldn't overwrite old states while still reading them. Now each cell keeps **both** states itself. `generate()` works in two passes:

1. Every cell calls `savePrevious()`: `previous = state`.
2. Neighbors are counted with **`previous`**, and the new state is written to **`state`** with `newState()`.

Because all counting uses `previous`, it doesn't matter that some neighbors already have a new `state`. It's the same "compute from the old generation" idea, just stored differently.

```java
neighbors += board[x+i][y+j].previous;
...
neighbors -= board[x][y].previous;
```

### The rules

```java
if      ((board[x][y].state == 1) && (neighbors <  2)) board[x][y].newState(0);
else if ((board[x][y].state == 1) && (neighbors >  3)) board[x][y].newState(0);
else if ((board[x][y].state == 0) && (neighbors == 3)) board[x][y].newState(1);
// else do nothing!
```

There's no `else` this time. A cell that doesn't change simply keeps its `state`, which isn't overwritten. (The book checks `.state` here. At that moment `state` still equals `previous`, because the cell itself hasn't been updated yet, so that's fine.)

### Drawing with history

```java
if      (previous == 0 && state == 1) fill(0, 0, 255);  // born
else if (state == 1)                  fill(0);          // alive
else if (previous == 1 && state == 0) fill(255, 0, 0);  // died
else                                  fill(255);        // dead
```

This is something you couldn't do with a single `int`: the cell knows where it came from.

### init()

`init()` builds a fresh grid of `new Cell(i*w, j*w, w)`. Each Cell picks a random state in its constructor and sets `previous` to the same value. Clicking calls `init()` again.

## Key idea

Turning a cell into an object lets it carry more than one value. Here it keeps its previous state, so one grid is enough (count neighbors from `previous`, write to `state`), and the display can show change (born/died). This opens the door to the CA variations of 7.9.

## Things to try

- Add an `int age` to Cell that counts how many generations it has been alive. Color live cells by age (e.g. `fill(0, age*10, 0)`).
- Draw only cells that changed: skip the black and white ones. You see just the "activity" of the system.
- Count how many cells were born and how many died each frame, and print it with `println()`. Does it settle to a steady number?
- Give `display()` a circle instead of a square, or let its size depend on the state.

## Related exercises (hints only)

These are the 7.9 variations (CellularAutomata.pdf, pages 29-31). The Cell class makes most of them easier.

- **Exercise 7.9** (hexagon grid, six neighbors): The hard part is the neighbor lookup. In a hex grid where every other row is shifted half a cell, which six (column, row) pairs touch a cell? Does it depend on whether the row is even or odd?
- **Exercise 7.10** (probabilistic rules): Replace "dies" with "dies if `random(1) < 0.8`". Only the `if` chain changes.
- **Exercise 7.11** (Wolfram CA with float states): Go back to Example 7.1. `cells` becomes `float[]`, the display uses the state as a gray value, and the rule compares with thresholds like 0.5 instead of looking up an index.
- **Exercise 7.12** (pixel = cell, color = state): Use `loadPixels()` / `pixels[]`, one cell per pixel. Averaging the neighbors' colors gives a blur.
- **Exercise 7.13** (color by how long alive or dead): Add a counter to Cell that resets when the state changes. Can the counter also feed into the rules?
- **Exercise 7.14** (CA rules in a flocking system): Give each Boid from Example 6.9 a state. Its neighbors are the boids within some distance, so the neighborhood changes every frame.
- **Exercise 7.15** (nesting): Each cell holds a small CA (or a few boids) of its own and draws it inside its square.
