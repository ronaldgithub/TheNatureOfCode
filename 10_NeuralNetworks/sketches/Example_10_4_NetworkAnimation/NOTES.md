# Example 10.4: Animating neural network diagram

Book: *The Nature of Code* (1st ed.), Chapter 10 Neural Networks, 10.8 (NeuralNetworks.pdf, pages 30-36).
Files: [Example_10_4_NetworkAnimation.pde](Example_10_4_NetworkAnimation.pde) (main), [Network.pde](Network.pde), [Neuron.pde](Neuron.pde), [Connection.pde](Connection.pde) (classes).

```powershell
Invoke-Sketch 10_NeuralNetworks\sketches\Example_10_4_NetworkAnimation
```

## What it does

The same four-neuron diamond as Example 10.3. Every so often, the left neuron briefly grows bigger ("fires"), and two black dots shoot along its connections to the top and bottom neurons, slowing down as they arrive. Now and then those neurons fire too, and dots travel on to the right neuron.

(The neurons flashing bigger is added, like the web version.)

## Feed forward

Data flows from left to right through the network:

1. Every 30 frames, `network.feedforward(random(1))` sends a random input (0 to 1) into the **first** neuron.
2. A neuron **adds up** its inputs in `sum`.
3. **Activation**: if `sum > 1`, the neuron **fires** and resets `sum` to 0.
4. Firing sends `sum` along every outgoing connection; each connection multiplies it by its **weight**.
5. The next neuron receives that value as an input (back to step 2).

The left neuron gets inputs below 1, so it usually needs two or three inputs before it fires.

## Animating instead of computing

A real network would pass the value on instantly:

```java
void feedforward(float val) {
  b.feedforward(val*weight);
}
```

But we want to **see** it travel. So the connection starts an animation and stores the value for later:

```java
void feedforward(float val) {
  output = val*weight;           // remember what to deliver
  sender = a.location.copy();    // the dot starts at neuron a
  sending = true;
}
```

Every frame, `update()` moves the dot toward b with `lerp()`:

```java
sender.x = lerp(sender.x, b.location.x, 0.1);
sender.y = lerp(sender.y, b.location.y, 0.1);
```

`lerp(start, stop, 0.1)` gives the value 10% of the way from start to stop. Doing that every frame makes the dot move fast at first and slow down near b (it covers 10% of the **remaining** distance each frame). When it's closer than 1 pixel, the connection delivers the value: `b.feedforward(output)`.

`Network.update()` calls `update()` on every connection of every neuron.

### Differences from the book

- The book declares `int sum = 0;`. Java allows `sum += input` with an int and a float, but it cuts off the decimals. With inputs below 1, the sum would stay 0 forever and no neuron would ever fire. Here `sum` is a `float`.
- `PVector.get()` is `copy()` in current Processing.
- Neurons flash bigger when they fire (`r = 32`, then shrink back with `lerp()`), and the connections are drawn before the neuron dots, so the dots are on top.

## Key idea

Feed forward means each neuron sums its inputs and, when activated, passes its output (times the connection weight) on to the next neurons. To animate it, a connection doesn't deliver instantly: it moves a dot from a to b and only delivers when the dot arrives.

## Things to try

- Change `frameCount % 30` to `% 10`. Does the network get busy?
- Change the lerp amount 0.1 to 0.03.
- Change the firing threshold from 1 to 0.5.
- Make the right neuron print something when it fires: that's the network's output.

## Related exercises (hints only)

- **Exercise 10.5** (generate the layout): Make layers with loops: for each layer, a column of neurons at the same x, and connect every neuron in one layer to every neuron in the next. Or place neurons on a circle.
- **Exercise 10.6** (forward and backward connections): Neuron b also needs a list of incoming connections. A connection can then send in either direction (from a to b, or from b to a).
- **Exercise 10.7** (moving bodies instead of lerp): The traveling dot becomes a Vehicle that **seeks** or **arrives** at neuron b (Chapter 6).

## The end of the book

This is the last example in the book. The Ecosystem Project step 10: give your creatures a brain (reinforcement learning), or visualize a brain as part of a creature.
