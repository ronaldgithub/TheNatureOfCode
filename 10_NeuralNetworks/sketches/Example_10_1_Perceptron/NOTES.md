# Example 10.1: The Perceptron

Book: *The Nature of Code* (1st ed.), Chapter 10 Neural Networks, 10.1 to 10.4 (NeuralNetworks.pdf, pages 1-17).
Files: [Example_10_1_Perceptron.pde](Example_10_1_Perceptron.pde) (main), [Perceptron.pde](Perceptron.pde), [Trainer.pde](Trainer.pde) (classes).

```powershell
Invoke-Sketch 10_NeuralNetworks\sketches\Example_10_1_Perceptron
```

## What it does

A gray line crosses the window diagonally: y = 2x + 1. Small circles appear one per frame, scattered at random. Each circle is black or open, depending on the perceptron's guess for that point. A black line shows the perceptron's own idea of where the line is. At first it's way off and the black and open circles are mixed up. Within a few seconds, the black line swings onto the gray one, and all points on one side are black and all on the other side open.

(The gray and black lines are added from the web version; the book only draws the circles.)

![After training: the black line lies on the gray line](Example_10_1_Perceptron.png)

After training, the black line covers the gray one. Every point to the upper right is black (answer −1, because y < f(x)) and every point to the lower left is open. The line slopes *down* to the right because y points down in Processing: as x grows, 2x + 1 grows, so the line moves lower on screen.

## Neural networks (10.1)

A computer is great at fast, exact calculation, but bad at things a brain does easily, like recognizing a face. An **artificial neural network** is a model loosely inspired by the brain: many simple units (neurons) connected together. Its strength is that it can **learn**: it adjusts itself based on examples. Three kinds of learning:

- **Supervised learning**: you give inputs with known answers; the network learns from its mistakes. (This example.)
- **Unsupervised learning**: no answers; the network looks for patterns itself (e.g. clustering).
- **Reinforcement learning**: the network acts, observes the result, and adjusts. (Example 10.2.)

The book lists common uses: pattern recognition, time series prediction, signal processing, control (self-driving cars), soft sensors and anomaly detection.

## The perceptron (10.2)

Frank Rosenblatt, 1957: the simplest neural network, **one neuron**. It follows the **feed-forward** model: inputs go in, an output comes out.

1. **Receive inputs**, e.g. x1 = 12, x2 = 4.
2. **Weight** each input: multiply by a weight (e.g. 0.5 and -1): 6 and -4.
3. **Sum** them: 6 + -4 = 2.
4. **Output**: pass the sum through an **activation function**. Here: the **sign**: +1 if positive, -1 if negative. sign(2) = +1.

```java
float sum = 0;
for (int i = 0; i < inputs.length; i++) {
  sum += inputs[i]*weights[i];
}
if (sum > 0) return 1;
else return -1;
```

## Classifying points (10.3)

A perceptron with inputs x and y can say on which side of a line a point is: +1 or -1.

### The bias

Problem: for the point (0, 0), the sum is 0 whatever the weights are. So a third input is added, the **bias**, which is **always 1** and has its own weight. For (0, 0), the output is just the bias weight: it decides on which side the origin lies. That's why `Trainer` puts `inputs[2] = 1`.

## Training (10.4)

Random weights give a 50/50 guess. To learn (supervised):

1. Give the perceptron inputs with a known answer.
2. Let it guess.
3. Compute the **error** = desired - guess.
4. Adjust all weights according to the error.
5. Repeat.

### The error

The output is only +1 or -1, so the error is 0 (correct), +2 or -2. Compare with steering (Chapter 6): **steering = desired velocity - current velocity**. That was also an error.

### Adjusting the weights

```text
new weight = weight + error * input * c
```

- `error * input`: a weight changes in the direction that reduces the error, more for inputs that contributed more.
- `c` is the **learning constant** (like maxforce in steering). Large: learns fast but may overshoot. Small: slow but more precise. Here 0.01.

### The training data

```java
int answer = 1;
if (y < f(x)) answer = -1;
```

The program **knows** the right answer (it has the formula), just like we knew "to be or not to be" in Chapter 9. We don't need a perceptron for this. The point is to show the algorithm on a problem where we can easily check it works.

### Example data

Five made-up training points, as `setup()` makes them (also in a comment in the sketch):

| i | x | y | f(x) = 2x+1 | y < f(x)? | answer | inputs |
| --- | --- | --- | --- | --- | --- | --- |
| 0 | 37.5 | -82.1 | 76.0 | yes | -1 | { 37.5, -82.1, 1 } |
| 1 | -120.4 | 30.2 | -239.8 | no | +1 | { -120.4, 30.2, 1 } |
| 2 | 81.9 | 170.6 | 164.8 | no | +1 | { 81.9, 170.6, 1 } |
| 3 | -61.3 | -190.7 | -121.6 | yes | -1 | { -61.3, -190.7, 1 } |
| 4 | 0.0 | 0.0 | 1.0 | yes | -1 | { 0.0, 0.0, 1 } |

- **x and y** are random values between −200 and 200, from `random(-width/2, width/2)` and `random(-height/2, height/2)`.
- **answer** is −1 if y < f(x), otherwise +1.
- **inputs** is what `Trainer` stores. The third value is always 1, for the bias.
- **Row 2** lies very close to the line (170.6 against 164.8). Points like this are the hardest for the perceptron to get right.
- **Row 4** is the origin. It shows why the bias is needed: without it, the weighted sum there is always 0.

*Try it:* is (100, 100) a −1 or a +1? Work out f(100) first.

### Above or below?

In Processing, y points **down**. So `y < f(x)` means the point is **higher on screen** than the line: answer -1, drawn black once the perceptron learned. Points lower on screen: +1, open circles.

### The perceptron's line (added)

The perceptron switches between +1 and -1 where the sum is 0: `w0*x + w1*y + w2 = 0`. Solve for y: `y = -(w2 + w0*x) / w1`. That's the black line. When it matches the gray line, the perceptron has learned the line.

### One point per frame

`draw()` trains on just **one** point per frame and then draws all points up to `count` with the current guesses, so you can watch it learn. After 2000 points, `count` wraps around to 0.

`frameRate(5)` in `setup()` slows it down a lot (the default is 60 frames per second), so you can follow each step. Since it trains one point per frame, this also means 5 training steps per second.

### Wrapping around with `%`

```java
count = (count + 1) % training.length;
```

This line moves to the next training point, and after the last one it starts over at the first.

`%` (modulo) gives the **remainder** after dividing. `training.length` is 2000, so:

| count | count + 1 | (count + 1) % 2000 |
| --- | --- | --- |
| 0 | 1 | 1 |
| 1 | 2 | 2 |
| ... | ... | ... |
| 1998 | 1999 | 1999 |
| 1999 | 2000 | **0** |

As long as `count + 1` is smaller than 2000, the remainder is just `count + 1`. Once it reaches 2000, the remainder is 0 and counting starts again.

**Why it's needed:** the array only has indexes 0 to 1999. Without `% training.length`, `count` would become 2000 and `training[count]` would crash with an `ArrayIndexOutOfBoundsException`.

It's the same as:

```java
count++;
if (count == training.length) count = 0;
```

The modulo version just fits on one line. Writing `training.length` instead of `2000` means it still works if you change the array size.

**`count` does two jobs in `draw()`:**

1. In `ptron.train(training[count]...)` it picks the point to train on now.
2. In the drawing loop (`for (int i = 0; i < count; i++)`) it says how many points to draw.

*Think about it:* at 5 fps, `count` wraps around at frame 2000, after about 6.5 minutes. What will you see on the screen at that moment, and does the perceptron forget what it learned?

### Loop counter (added)

The bottom-left corner shows `[n]`: the number of times `draw()` has run, which is Processing's built-in `frameCount`. Because it trains one point per frame, n is also the number of training steps so far. (`count` wraps back to 0 after 2000; `frameCount` keeps going.) The text is drawn while the coordinate system is still translated, so the bottom-left corner is `(-width/2, height/2)`, not `(0, height)`.

## Key idea

A perceptron = weighted sum of inputs + activation function. It learns by nudging each weight by error × input × learning constant. With a bias input, it can learn any straight dividing line.

## Things to try

- Change `c` to 0.0001 or 0.1. How fast does the black line settle? Does it wobble?
- Change the line to `0.5*x - 50` or `-3*x`.
- Remove the bias (use 2 inputs and leave out `inputs[2]`). Can it still learn y = 2x + 1? Why not? (Hint: where must its line pass?)
- Print the weights every 100 frames. Do they settle?

## Related exercises (hints only)

- **Exercise 10.1** (find the weights with a genetic algorithm): The DNA is 3 floats (the weights). Fitness: how many of the 2000 training points the perceptron gets right with those weights. (Chapter 9's code.)
- **Exercise 10.2** (visualize the perceptron): Draw the three inputs on the left, the neuron in the middle and the output on the right. Line thickness = weight; color for positive/negative.
