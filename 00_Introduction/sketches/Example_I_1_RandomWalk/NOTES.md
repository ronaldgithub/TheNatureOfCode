# Example I.1: Traditional random walk

Book: *The Nature of Code* (1st ed.), Introduction, I.1 Random Walks and I.2 The Random Walker Class.
Files: [Example_I_1_RandomWalk.pde](Example_I_1_RandomWalk.pde) (main), [Walker.pde](Walker.pde) (class).

```powershell
Invoke-Sketch 00_Introduction\sketches\Example_I_1_RandomWalk
```

## What it does

A single black pixel starts in the centre of the window. Every frame it takes one step of one pixel in a random direction (right, left, down or up), and it leaves a trail.

## How a Processing sketch starts

1. `Ctrl+Shift+B` (or `Invoke-Sketch`) runs `Processing.exe cli --sketch=<folder> --run`.
2. **Processing combines all tabs** (`.pde` files in the folder, main file first) into **one Java class** that extends `PApplet`:

   ```java
   public class Example_I_1_RandomWalk extends PApplet {
     Walker walker;
     void setup() { ... }
     void draw()  { ... }
     class Walker { ... }    // the Walker tab becomes an inner class
     public static void main(String[] args) { PApplet.main("Example_I_1_RandomWalk"); }
   }
   ```

   This is why the **folder name must match the main file name**, and why `Walker` can use `width`, `height`, `random()` and `point()` directly.
3. Java compiles and starts it. Processing then calls:
   - `setup()`: **once**, at the start
   - `draw()`: **over and over**, about 60 times per second, until the window closes

   You never call `setup()` or `draw()` yourself.

## The main file

```java
Walker walker;
```

This declares a variable for a `Walker` object. It is still empty (`null`). It is declared outside the functions so that both `setup()` and `draw()` can use it.

```java
void setup() {
  size(640, 480);          // window size in pixels
  walker = new Walker();   // create the walker: runs the Walker() constructor
  background(255);         // paint the window white (255 = white, 0 = black)
}
```

The order matters: `size()` comes first, so `width` and `height` are known when the walker is created.

```java
void draw() {
  walker.step();   // move one pixel in a random direction
  walker.show();   // draw a dot at the new position
}
```

`background()` is called only in `setup()`, not in `draw()`, so old dots are never erased. That gives the **trail**. If you put `background(255)` at the top of `draw()`, you see only one moving dot.

## The Walker class

A class is a **blueprint**: it bundles data (the position) with behaviour (move, draw).

- `int x; int y;`: these **fields** hold the position, in whole pixels.
- **Constructor** `Walker()`: runs once on `new Walker()` and puts the walker in the centre (`width/2`, `height/2`). `this.x` means "the x of *this* walker". The `this.` is optional, but it makes the code clearer.
- `show()`: `stroke(0)` sets the colour to black, then `point(x, y)` draws one pixel.
- `step()`:

  ```java
  int choice = floor(random(4));
  ```

  `random(4)` gives a decimal number from 0.0 up to (not including) 4.0. `floor()` rounds it down, so `choice` is **0, 1, 2 or 3**, each with a 25% chance.

  | choice | effect | direction |
  |---|---|---|
  | 0 | `x++` | right |
  | 1 | `x--` | left |
  | 2 | `y++` | down (in Processing **y grows downwards**) |
  | 3 | `y--` | up |

## Flow

```
setup():  window → walker in the centre → white background
draw():   step → show → step → show → ... (about 60× per second)
```

## Things to notice / try

- On average the walker goes nowhere, because all directions are equally likely. The pattern only spreads out slowly.
- Nothing stops it from walking off the screen. Try keeping `x` and `y` inside the window.
- The book's variation allows 9 possible steps (including diagonals and standing still) with `random(-1, 2)` for both x and y.
