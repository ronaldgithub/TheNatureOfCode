class Connection {
  // The connection's data
  float weight;
  Neuron a;
  Neuron b;

  // Variables to track the animation
  boolean sending = false;
  PVector sender;      // where the traveling dot is
  float output = 0;    // the value it carries to b

  Connection(Neuron from, Neuron to, float w) {
    weight = w;
    a = from;
    b = to;
  }

  // Start sending: the dot starts at neuron a
  void feedforward(float val) {
    output = val*weight;
    sender = a.location.copy();
    sending = true;
  }

  // Move the dot toward b; when it arrives, pass the output on
  void update() {
    if (sending) {
      sender.x = lerp(sender.x, b.location.x, 0.1);
      sender.y = lerp(sender.y, b.location.y, 0.1);
      float d = PVector.dist(sender, b.location);
      if (d < 1) {
        b.feedforward(output);
        sending = false;
      }
    }
  }

  // A line (thicker = bigger weight) and the traveling dot
  void display() {
    stroke(0);
    strokeWeight(1+weight*4);
    line(a.location.x, a.location.y, b.location.x, b.location.y);
    if (sending) {
      fill(0);
      strokeWeight(1);
      ellipse(sender.x, sender.y, 16, 16);
    }
  }
}
