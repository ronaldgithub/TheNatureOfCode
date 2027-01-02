// Example 10.4: Animating neural network diagram
// The Nature of Code (1st edition), Chapter 10 Neural Networks, section 10.8
//
// Run (from the repo root):
//   Invoke-Sketch 10_NeuralNetworks\sketches\Example_10_4_NetworkAnimation
//   & "C:\Program Files\Processing\Processing.exe" cli --sketch="10_NeuralNetworks\sketches\Example_10_4_NetworkAnimation" --run
//   or press Ctrl+Shift+B in VS Code with this file open
//
// The network from Example 10.3, now animated. Every 30 frames a random
// input (0 to 1) goes into the left neuron. A neuron adds up what it
// receives; when the sum is over 1, it "fires": a dot travels along each
// of its connections to the next neuron, carrying sum * weight.
// (The book declares "int sum", which would always stay 0 because the
// inputs are below 1; here it's a float. The neuron flashing bigger when
// it fires is added, like the web version.)

Network network;

void setup() {
  size(640, 360);
  network = new Network(width/2, height/2);

  Neuron a = new Neuron(-200, 0);
  Neuron b = new Neuron(0, 100);
  Neuron c = new Neuron(0, -100);
  Neuron d = new Neuron(200, 0);

  network.connect(a, b);
  network.connect(a, c);
  network.connect(b, d);
  network.connect(c, d);

  network.addNeuron(a);
  network.addNeuron(b);
  network.addNeuron(c);
  network.addNeuron(d);
}

void draw() {
  background(255);
  // update() moves the traveling dots on all connections
  network.update();
  network.display();

  // Send in a new input every 30 frames
  if (frameCount % 30 == 0) {
    network.feedforward(random(1));
  }
}
