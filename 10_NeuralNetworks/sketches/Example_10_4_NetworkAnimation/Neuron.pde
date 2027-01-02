class Neuron {
  PVector location;
  ArrayList<Connection> connections;
  float sum = 0;   // the inputs received so far
  float r = 16;    // size; jumps up when the neuron fires (added)

  Neuron(float x, float y) {
    location = new PVector(x, y);
    connections = new ArrayList<Connection>();
  }

  void addConnection(Connection c) {
    connections.add(c);
  }

  // Receive an input
  void feedforward(float input) {
    // Accumulate the sum
    sum += input;
    // Activation: fire when the sum is over 1, then start again from 0
    if (sum > 1) {
      fire();
      sum = 0;
    }
  }

  // Send the sum out through all connections
  void fire() {
    r = 32;
    for (Connection c : connections) {
      c.feedforward(sum);
    }
  }

  void display() {
    // Draw the connections first, so the neurons are on top
    for (Connection c : connections) {
      c.display();
    }
    stroke(0);
    strokeWeight(1);
    fill(0);
    ellipse(location.x, location.y, r, r);
    // Shrink back to the normal size
    r = lerp(r, 16, 0.1);
  }
}
