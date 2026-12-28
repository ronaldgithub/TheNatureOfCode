# Example 1.1: Bouncing ball with no vectors

Book: *The Nature of Code* (1st ed.), Chapter 1 Vectors, 1.1 Vectors, You Complete Me (Vectors.pdf, pages 2-4).
File: [Example_1_1_BouncingBallNoVectors.pde](Example_1_1_BouncingBallNoVectors.pde)

```powershell
Invoke-Sketch 01_Vectors\sketches\Example_1_1_BouncingBallNoVectors
```

## What it does

A gray ball moves in a straight line at a constant speed and bounces off the four edges of a small 200 × 200 window. Nothing new yet: this is the "before" picture. Example 1.2 does exactly the same with vectors.

## What is a vector?

A (Euclidean) vector is something with a **magnitude** (how much, how long) and a **direction** (which way). You draw it as an arrow. Think of it as an instruction: "from here, go this far in that direction".

In 2D you store a vector as two numbers, (x, y):

| vector | instruction |
|---|---|
| (-15, 3) | 15 steps west, 3 steps north |
| (3, 4) | 3 steps east, 4 steps north |
| (2, -1) | 2 steps east, 1 step south |

(The book says "five steps north" for (3, 4). That's a typo: it should be four. The *length* of (3, 4) is 5, which is probably where the 5 came from. More on length in 1.5.)

Note: in Processing, **y points down**. So on screen, (2, -1) actually moves *up*. The book's "north/south" is a map picture.

## The code step by step

```java
float x = 100;
float y = 100;
float xspeed = 1;
float yspeed = 3.3;
```

Location and speed. Each concept needs **two** variables: one for x, one for y.

```java
x = x + xspeed;
y = y + yspeed;
```

The motion rule: **new location = old location + speed**, done once per frame, for x and for y separately.

```java
if ((x > width) || (x < 0)) {
  xspeed = xspeed * -1;
}
```

Bounce: if the ball is past the left or right edge, flip the sign of `xspeed` (1 becomes -1, so it moves the other way). Same for y. `||` means "or".

## Key idea: why vectors?

Every concept in the world needs an x and a y: location, speed, acceleration, wind, friction, target... In 3D you'd need a z for each too. That's a lot of variables and a lot of repeated lines.

A vector bundles x and y into **one** thing:

```java
// instead of               // we'd like
float x, y;                 PVector location;
float xspeed, yspeed;       PVector velocity;
```

Location is a vector too: it's the arrow from the origin (0, 0) to the point. And the motion rule becomes one idea: **location = location + velocity**.

But Processing's `+` only works on numbers (`int`, `float`), not on objects. So `location = location + velocity;` won't compile. `PVector` has its own functions for that, which is what section 1.3 is about.

Vectors don't let you do anything *new* yet. They make the code simpler and give you ready-made math for motion.

## Things to try

- Change `yspeed` to `-3.3` or `xspeed` to `5`. Predict where it goes first.
- Notice the ball goes **half off** the edge before it bounces. Why? (Hint: where is (x, y) on the circle?) How could you fix that?
- Make the window `640 × 360`. Does anything else need to change?
