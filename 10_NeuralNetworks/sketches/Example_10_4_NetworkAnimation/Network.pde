class Network {
  ArrayList<Neuron> neurons;
  PVector location;

  Network(float x, float y) {
    location = new PVector(x, y);
    neurons = new ArrayList<Neuron>();
  }

  void addNeuron(Neuron n) {
    neurons.add(n);
  }

  void connect(Neuron a, Neuron b) {
    Connection c = new Connection(a, b, random(1));
    a.addConnection(c);
  }

  // Feed an input into the first neuron (the one on the left)
  void feedforward(float input) {
    Neuron start = neurons.get(0);
    start.feedforward(input);
  }

  // Update the animation of every connection
  void update() {
    for (Neuron n : neurons) {
      for (Connection c : n.connections) {
        c.update();
      }
    }
  }

  void display() {
    pushMatrix();
    translate(location.x, location.y);
    for (Neuron n : neurons) {
      n.display();
    }
    popMatrix();
  }
}
