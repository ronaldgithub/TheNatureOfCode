# Example 10.3: Neural network diagram

Book: *The Nature of Code* (1st ed.), Chapter 10 Neural Networks, 10.6 and 10.7 (NeuralNetworks.pdf, pages 23-30).
Files: [Example_10_3_NetworkDiagram.pde](Example_10_3_NetworkDiagram.pde) (main), [Network.pde](Network.pde), [Neuron.pde](Neuron.pde), [Connection.pde](Connection.pde) (classes).

```powershell
Invoke-Sketch 10_NeuralNetworks\sketches\Example_10_3_NetworkDiagram
```

## What it does

A diamond of four black dots (neurons): one left, one top, one bottom, one right. Lines connect left → top, left → bottom, top → right and bottom → right. The lines have different thicknesses (random weights). It's a still picture.

## It's a "network" (10.6)

A single perceptron can only solve **linearly separable** problems: problems where one straight line separates the two classes. Example 10.1 was one.

- **AND** and **OR** are linearly separable: in their truth tables you can draw a line between true and false.
- **XOR** (exclusive or: true when exactly one is true) is **not**. No single line separates the trues from the falses.

But two perceptrons can do it: one for OR, one for NOT AND, then combine them. That's a **multi-layered perceptron**:

- **input** layer: receives the inputs,
- **hidden** layer(s): connected to neither inputs nor outputs directly,
- **output** layer: gives the result.

Training such a network needs **backpropagation**: the error is fed backward through the network to adjust every weight. That needs the sigmoid activation function and some calculus, so the book doesn't cover it (the book's website has an XOR example). Instead, the rest of the chapter builds a **visual** network.

## The code step by step (10.7)

### Neuron

A location (and a list of connections). Drawn as a dot.

### Network

Like a particle system: an ArrayList of neurons, plus its own location. In `display()`, `translate(location)` first, so the neurons' locations are **relative** to the network's center. That's why the neurons have coordinates like (-200, 0).

### Connection

Two neurons (from `a` to `b`) and a **weight**, drawn as a line with `strokeWeight(weight*4)`.

### Who stores the connection?

```java
void connect(Neuron a, Neuron b) {
  Connection c = new Connection(a, b, random(1));
  a.addConnection(c);
}
```

The book explains why the **neuron** stores its connections instead of the network: later we feed data **forward**. Neuron a has to know where to send its output, so a keeps a list of its outgoing connections. (Only one direction for now.)

Each neuron draws its own connections in `display()`.

## Key idea

A single neuron can only draw one straight line; networks with hidden layers can solve more (like XOR). In code, a network is a list of Neuron objects, and each neuron keeps a list of its outgoing Connection objects (with a weight).

## Things to try

- Add a fifth neuron and connect it.
- Draw the weight as text in the middle of each connection.
- Color connections by weight: `stroke(255 * weight, 0, 0)`.
- Put the neurons in a circle with `cos()` and `sin()` (Chapter 3). That's a start on Exercise 10.5.
