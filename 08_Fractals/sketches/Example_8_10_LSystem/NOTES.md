# Example 8.10: LSystem

Book: *The Nature of Code* (1st ed.), Chapter 8 Fractals, 8.6 (Fractals.pdf, pages 31-34).
Files: [Example_8_10_LSystem.pde](Example_8_10_LSystem.pde) (main), [Rule.pde](Rule.pde), [LSystem.pde](LSystem.pde), [Turtle.pde](Turtle.pde) (classes).

```powershell
Invoke-Sketch 08_Fractals\sketches\Example_8_10_LSystem
```

## What it does

At first there's one vertical line from the bottom of the window. Each click grows it into a more detailed plant: a few branches, then twigs, then a full, feathery bush-like plant with branches bending left and right. After 5 clicks it stops.

(The book shows only the main tab; Rule, LSystem and Turtle follow the web version.)

## Sentences as drawing instructions

The trick: give each character a **drawing meaning**. A common alphabet is "FG+-[]", known as **turtle graphics** (from the LOGO language: a turtle you give commands to):

| Char | Meaning | Processing |
|---|---|---|
| F | draw a line and move forward | `line(0,0,len,0); translate(len,0);` |
| G | move forward without drawing | `translate(len,0);` |
| + | turn right | `rotate(theta);` |
| - | turn left | `rotate(-theta);` |
| [ | save the current location | `pushMatrix();` |
| ] | go back to the saved location | `popMatrix();` |

`[` and `]` work exactly like in the recursive tree: save, draw a branch, come back.

This example uses:

- Axiom: `F`
- Rule: `F -> FF+[+F-F-F]-[-F+F+F]`
- Angle: 25°

Read the rule as: "go forward twice, turn right, then a branch that bends right-left-left, then turn left and a branch that bends left-right-right."

## The three classes

- **Rule**: one production rule: a char `a` (predecessor) and a String `b` (successor).
- **LSystem**: the sentence, the rules and the generation count. `generate()` builds the next sentence with a StringBuffer: each character is replaced by the successor of a matching rule, or kept as it is when no rule matches (`+`, `-`, `[`, `]` stay the same).
- **Turtle**: walks through the sentence character by character and calls the matching Processing functions. `changeLen()` scales the step length.

## The main tab

```java
Rule[] ruleset = new Rule[1];
ruleset[0] = new Rule('F', "FF+[+F-F-F]-[-F+F+F]");
lsys = new LSystem("F", ruleset);
turtle = new Turtle(lsys.getSentence(), width/4, radians(25));
```

Each click: `lsys.generate()`, give the new sentence to the turtle, and halve the length (each F becomes FF, so the plant would otherwise double in height).

### Differences from the book

- The turtle draws along the x-axis (`line(0,0,len,0)`). The book's `draw()` translates to the bottom of the window but forgets to rotate, so the plant would grow to the right, half off screen. Here `rotate(-PI/2)` makes it grow upward (the web version does this too).
- The book's turtle code checks `c == 'F'` twice; the second one should be `'G'`. Fixed in Turtle.
- Every generation multiplies the number of F's by 8 (the rule has 8 F's): 1, 8, 64, 512, 4096, 32768. Generation 6 would have over 260,000 lines every frame, so clicking stops at 5.

## Key idea

An L-system separates **what to grow** (rules that rewrite a sentence) from **how to draw it** (a turtle that reads the sentence). With a few characters and one rule, you get realistic plants.

## Things to try

- Change the angle to 20° or 35° (in `setup()`).
- Try other classic rules (from *The Algorithmic Beauty of Plants*), with axiom `F` and angle 25°:
  - `F -> F[+F]F[-F]F`
  - `F -> FF-[-F+F+F]+[+F-F-F]`
- The Koch curve as an L-system: axiom `F`, rule `F -> F+F--F+F`, angle 60°. (Remove the `rotate(-PI/2)`, start at the left side and make the length shrink by 1/3.)
- Color the lines by how deep you are: count `[` and `]` in `render()`.

## Related exercises (hints only)

- **Exercise 8.12** (L-system to objects in an ArrayList, no matrix transformations): Instead of `translate()`/`rotate()`, the turtle keeps its own PVector position and heading. F adds a Branch from the position to position + heading × len. For `[` and `]`, keep a list of saved positions and headings (a stack).
- **Exercise 8.13** (features from *The Algorithmic Beauty of Plants*): Chapter 1 of that book (free online) has extra characters and **stochastic** rules: one predecessor with several possible successors, chosen at random. Rule could get a probability.
- **Exercise 8.14** (fractals in audio or text): An L-system sentence is just a sequence. What if each character were a note, or a word?
