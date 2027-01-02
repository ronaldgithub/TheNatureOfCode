// Example 10.3: Neural network diagram
// The Nature of Code (1st edition), Chapter 10 Neural Networks, section 10.7
//
// Run (from the repo root):
//   Invoke-Sketch 10_NeuralNetworks\sketches\Example_10_3_NetworkDiagram
//   & "C:\Program Files\Processing\Processing.exe" cli --sketch="10_NeuralNetworks\sketches\Example_10_3_NetworkDiagram" --run
//   or press Ctrl+Shift+B in VS Code with this file open
//
// A drawing of a small network: four neurons (dots) and the connections
// between them (lines). Line thickness shows the connection's weight.
// The network doesn't compute anything yet; Example 10.4 animates it.

Network network;

void setup() {
  size(640, 360);
  // Make a Network, centered in the window
  network = new Network(width/2, height/2);

  // Make the Neurons (locations relative to the network's center)
  Neuron a = new Neuron(-200, 0);
  Neuron b = new Neuron(0, 100);
  Neuron c = new Neuron(0, -100);
  Neuron d = new Neuron(200, 0);

  // Make connections between the neurons
  network.connect(a, b);
  network.connect(a, c);
  network.connect(b, d);
  network.connect(c, d);

  // Add the Neurons to the network
  network.addNeuron(a);
  network.addNeuron(b);
  network.addNeuron(c);
  network.addNeuron(d);
}

void draw() {
  background(255);
  network.display();
}
