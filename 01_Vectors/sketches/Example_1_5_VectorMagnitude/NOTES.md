# Example 1.5: Vector magnitude

Book: *The Nature of Code* (1st ed.), Chapter 1 Vectors, 1.5 Vector Magnitude (Vectors.pdf, pages 15-16).
File: [Example_1_5_VectorMagnitude.pde](Example_1_5_VectorMagnitude.pde)

```powershell
Invoke-Sketch 01_Vectors\sketches\Example_1_5_VectorMagnitude
```

## What it does

The line from the center to the mouse again ([Example 1.3](../Example_1_3_VectorSubtraction/NOTES.md)), plus a black bar at the top. The **width of the bar is the length of the line**. Move the mouse away from the center and the bar grows; move it to the center and the bar disappears.

## Magnitude = length = Pythagoras

You know the x and y of a vector, but how long is the arrow itself? The arrow with its x and y parts forms a **right triangle**: x and y are the sides, the arrow is the hypotenuse. So Pythagoras gives the length:

```
a² + b² = c²      →      ‖v‖ = √(vx² + vy²)
```

`‖v‖` is the notation for "the magnitude of v".

Example: v = (3, 4) → √(9 + 16) = √25 = **5**. (That's the 5 from the book's typo in section 1.2.)

```java
float mag() {
  return sqrt(x*x + y*y);
}
```

Unlike `add()`, `sub()` and `mult()`, `mag()` doesn't change the vector. It **returns** a `float`.

## The code step by step

```java
float m = mouse.mag();
fill(0);
rect(0, 0, m, 10);
```

The length (in pixels) is used as the width of a rectangle at the top-left. It's drawn *before* `translate()`, so it starts at the real top-left corner.

## Key idea

**Magnitude = length of the arrow = √(x² + y²).** It's a scalar (one number), and it's never negative.

## Things to try

- Put the mouse in a corner. The bar is about 141 pixels. Can you calculate why? (Hint: the center is (100, 100).)
- `println(mouse.mag());` and check (3, 4)-style points yourself.
- Draw the bar *after* `translate()`. What happens?
