# Example 7.1: Wolfram elementary cellular automata

Book: *The Nature of Code* (1st ed.), Chapter 7 Cellular Automata, 7.1 to 7.4 (CellularAutomata.pdf, pages 1-17).
Files: [Example_7_1_WolframCA.pde](Example_7_1_WolframCA.pde) (main), [CA.pde](CA.pde) (class).

```powershell
Invoke-Sketch 07_CellularAutomata\sketches\Example_7_1_WolframCA
```

## What it does

A single black square appears at the top center. Row by row, a pattern of black and white squares grows downward into a triangle made of smaller and smaller triangles (the **Sierpinski triangle**). When it reaches the bottom of the window, it stops.

Each row is **one generation** of a one-dimensional CA. The picture is just the history of that one row, stacked downward.

(The book shows the CA class; the main tab follows the web version.)

## What is a cellular automaton?

A CA is a system of **cells** with three properties:

1. Each cell has a **state**. The simplest is 0 or 1 (off/on, white/black).
2. The cells live in a **grid**. Here the grid is a single row (1D). In the Game of Life it is 2D.
3. Each cell has a **neighborhood**: the cells next to it.

Time goes in steps called **generations**. The new state of a cell depends only on its own state and its neighbors' states in the previous generation. There is no central control. Complex patterns appear from simple local rules (**emergence**, just like the flocking in Chapter 6).

## Wolfram's elementary CA

- **1D**: a row of cells.
- **2 states**: 0 or 1.
- **Neighborhood of 3**: left, me, right.

Three cells of 0 or 1 give 2³ = **8 possible neighborhoods**: 111, 110, 101, 100, 011, 010, 001, 000. A **rule set** says what each one becomes. Those 8 outcomes are 8 bits, so they form a binary number from 0 to 255, and that is the rule's name. For example:

```
neighborhood: 111 110 101 100 011 010 001 000
new state:     0   1   0   1   1   0   1   0     -> 01011010 = rule 90
```

There are 256 rules. Rule 90 gives the Sierpinski triangle, rule 30 looks random, rule 110 is complex.

## The code step by step

### The state: an array of ints

```java
cells = new int[width/w];
cells[cells.length/2] = 1;
```

The whole CA is just `int[] cells`. With a 640 px window and `w = 10`, there are 64 cells. Java fills a new `int` array with 0s, so only the center cell has to be set to 1.

### Neighbors are just i-1 and i+1

Because an array is ordered, the neighbors of cell `i` are `cells[i-1]` and `cells[i+1]`. No searching needed.

### Edge cases

Cell 0 has no left neighbor (`cells[-1]` would crash). The book lists three options:

1. **Edges stay constant** (used here): the loop runs from `1` to `cells.length-2`. The edges stay 0.
2. **Edges wrap around**: the row becomes a ring (left of cell 0 is the last cell).
3. **Edges get their own rules**: lots of extra code for little benefit.

### Two arrays: never overwrite while you read

```java
int[] nextgen = new int[cells.length];
for (int i = 1; i < cells.length-1; i++) {
  nextgen[i] = rules(cells[i-1], cells[i], cells[i+1]);
}
cells = nextgen;
```

This is the most important idea in the chapter. If you wrote straight into `cells[i]`, then cell `i+1` would read the **new** value of its left neighbor instead of the old one. All new states must be computed from the **same** old generation. So the new values go into `nextgen`, and only at the end does `nextgen` replace `cells`.

### rules(): from three bits to an index

```java
String s = "" + a + b + c;          // e.g. "101"
int index = Integer.parseInt(s, 2); // read as binary: 5
return ruleset[index];
```

The book first shows a long `if / else if` with eight cases. That works, but this version is shorter: the neighborhood **is** a 3-bit number, so use it as the array index.

The catch: neighborhood "111" becomes index 7, but in the table above, 111 is the **first** entry. So the rule set must be stored **in reverse order** (index 0 = outcome for 000). Rule 90 (`01011010`) reads the same backward and forward, so here it makes no difference. For rule 30 (`00011110`) you would store `{0,1,1,1,1,0,0,0}`.

### Drawing: generation sets the y

```java
rect(i*w, generation*w, w, w);
```

x is the cell index times the cell width. y is the generation number times the cell width, so every new generation is drawn one row lower. `draw()` does **not** call `background()`, so the earlier rows stay on screen. `generate()` stops once `generation` reaches `height/w`.

### Differences from the book

- The book writes `ruleset = {0,1,0,1,1,0,1,0};`. In Java, the `{...}` shorthand only works where the array is declared (`int[] r = {...};`). In an assignment you need `ruleset = new int[] {0,1,0,1,1,0,1,0};`.
- The book shows the drawing loop on its own. Here it is in a `display()` method of the CA class.

## Key idea

A CA is a grid of cells whose next state depends only on the neighbors' **current** states. So you always compute the whole next generation into a **separate array** first, then swap. In an elementary CA the neighborhood is a 3-bit number, which you can use directly as an index into the rule set.

## Things to try

- Change the rule set to rule 30: `{0,1,1,1,1,0,0,0}` (reversed `00011110`). Then try rule 110: `{0,1,1,1,0,1,1,0}`.
- Set `w = 2` or `w = 1` to see many more generations (it's slow with `rect()` at `w = 1`, but it works).
- Start from two black cells instead of one, far apart. What happens where the triangles meet?
- Make the edges wrap around: use `(i - 1 + cells.length) % cells.length` for the left neighbor and loop over all cells.

## Related exercises (hints only)

- **Exercise 7.1** (new random rule set at the bottom): `int(random(256))` gives a rule number. How do you turn a number into 8 bits? (Hint: `binary(n, 8)` gives a String, or use `(n >> i) & 1`.) Remember to reset `generation`, clear the cells and call `background()`.
- **Exercise 7.2** (random first generation): Change only the constructor. Which rules still show structure?
- **Exercise 7.3** (non-traditional look): Only `display()` needs to change. Circles? Colors by generation? Not on a grid?
- **Exercise 7.4** (scrolling to "infinity"): Keep a 2D array (or ArrayList) of the last `height/w` generations. Each frame, add a new row at the end and drop the oldest, then draw them all from the top.
- **Exercise 7.5** (one image per rule): Loop over rules 0-255, run each to the bottom, then `save("rule" + n + ".png")`. Compare the four Wolfram classes (7.5).
