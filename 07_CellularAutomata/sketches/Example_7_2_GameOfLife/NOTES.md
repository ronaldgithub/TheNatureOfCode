# Example 7.2: Game of Life

Book: *The Nature of Code* (1st ed.), Chapter 7 Cellular Automata, 7.6 and 7.7 (CellularAutomata.pdf, pages 20-27).
Files: [Example_7_2_GameOfLife.pde](Example_7_2_GameOfLife.pde) (main), [GOL.pde](GOL.pde) (class).

```powershell
Invoke-Sketch 07_CellularAutomata\sketches\Example_7_2_GameOfLife
```

## What it does

The window fills with a random grid of black (alive) and white (dead) squares. It churns quickly at first, like bacteria in a petri dish. After a while it settles down into still blocks, small blinking lines and the odd glider crawling diagonally across the grid. Click to start again with a new random board.

(The book shows the generate and draw code; the GOL class and the main tab follow the web version.)

## From 1D to 2D

John Conway's Game of Life (1970, made famous by Martin Gardner in *Scientific American*) is a 2D CA:

- **2D grid** of cells.
- **2 states**: 0 = dead, 1 = alive.
- **Neighborhood**: the 8 cells around a cell (plus the cell itself: 9 cells).

Nine cells give 2⁹ = 512 neighborhoods. Too many to list a rule for each, like we did with the 8 neighborhoods in the elementary CA. So the Game of Life uses rules based on **how many** neighbors are alive.

## The rules of life

1. **Death**: a live cell dies when it has
   - **4 or more** live neighbors (overpopulation), or
   - **1 or fewer** live neighbors (loneliness).
2. **Birth**: a dead cell with **exactly 3** live neighbors comes to life.
3. **Stasis**: in all other cases nothing changes (a live cell with 2 or 3 neighbors stays alive, a dead cell without exactly 3 stays dead).

Some patterns you may spot:

- **Still lifes**: never change (a 2×2 block).
- **Oscillators**: flip between states (a "blinker": 3 cells in a row that turn from horizontal to vertical and back).
- **Gliders**: a 5-cell shape that moves one cell diagonally every 4 generations. The cells don't move; the pattern does.

## The code step by step

### A 2D array

```java
int[][] board = new int[columns][rows];
board[i][j] = int(random(2));
```

`int[][]` is an array of arrays. `board[x][y]` is the cell in column x, row y. With `w = 8` and a 640×360 window, that's 80 columns and 45 rows. `int(random(2))` gives 0 or 1 (random(2) is 0.0 to 1.999..., and `int()` drops the decimals).

### Counting neighbors with a small loop

```java
int neighbors = 0;
for (int i = -1; i <= 1; i++) {
  for (int j = -1; j <= 1; j++) {
    neighbors += board[x+i][y+j];
  }
}
neighbors -= board[x][y];
```

The book first writes eight `if (board[..][..] == 1) neighbors++;` lines. But since a state is 0 or 1, you can just **add the states**: the sum is the number of live cells. The two loops visit the 3×3 block around (x, y). That block includes the cell itself, so its own state is subtracted afterward.

### Edges

Just like in Example 7.1, the loop skips the edges (`x` from 1 to `columns-2`). A cell on the edge would read `board[-1][..]` and crash. The edge cells keep state 0 (a new `next` array is all 0s).

### The rules in code

```java
if      ((board[x][y] == 1) && (neighbors <  2)) next[x][y] = 0;  // loneliness
else if ((board[x][y] == 1) && (neighbors >  3)) next[x][y] = 0;  // overpopulation
else if ((board[x][y] == 0) && (neighbors == 3)) next[x][y] = 1;  // birth
else                                             next[x][y] = board[x][y];  // stasis
```

The `else` matters: without it, a surviving cell would get 0 in `next`.

### Again: two arrays

The new states go into `next` and only replace `board` after **every** cell has been computed. Same reason as in 7.1: every cell must look at the **old** generation of its neighbors.

### Drawing

One square per cell: black when alive, white when dead. Unlike 7.1, here `draw()` clears the screen with `background(255)` each frame, because one frame shows one generation (an animation instead of a stacked history).

## Key idea

The Game of Life is a 2D CA whose rules depend only on **how many** of the 8 neighbors are alive. Adding up 0/1 states in a 3×3 loop gives that count. Lifelike behavior (growth, stability, oscillation, motion) emerges from three simple rules.

## Things to try

- Change `w` to 4 or 16. Does the behavior look different at a larger scale?
- Start with fewer live cells: `board[i][j] = (random(1) < 0.2) ? 1 : 0;`. Then try 0.5 and 0.8. Which dies out fastest?
- Slow it down with `frameRate(10);` in `setup()` to watch individual gliders and blinkers.
- Change the rules: birth on 3 or 6 neighbors ("HighLife"), or survival on 1-5. The rules are just numbers in one `if` chain.
- Put a glider in by hand in `init()`: clear the board, then set (1,0), (2,1), (0,2), (1,2), (2,2) to 1 (plus an offset so it isn't on the edge).

## Related exercises (hints only)

- **Exercise 7.6** (draw the board yourself): In `mouseDragged()`, turn `mouseX/w` and `mouseY/w` into a column and row and set that cell to 1. A key to pause `generate()` helps a lot.
- **Exercise 7.7** (wrap around): Loop over **all** cells and use `(x + i + columns) % columns` and `(y + j + rows) % rows`. Why the `+ columns`?
- **Exercise 7.8** (two arrays, swap them): Make `board` and `next` fields created once. After computing, swap the two references with a temporary variable instead of `new int[..][..]` every frame.
