class Connection {
  // A connection is between two neurons...
  Neuron a;
  Neuron b;
  // ...and has a weight
  float weight;

  Connection(Neuron from, Neuron to, float w) {
    weight = w;
    a = from;
    b = to;
  }

  // A connection is drawn as a line; thicker = bigger weight
  void display() {
    stroke(0);
    strokeWeight(weight*4);
    line(a.location.x, a.location.y, b.location.x, b.location.y);
  }
}
