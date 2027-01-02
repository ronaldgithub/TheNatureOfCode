class Perceptron {
  float[] weights;   // one weight per input (per target)
  float c;           // learning constant

  Perceptron(int n, float c_) {
    weights = new float[n];
    for (int i = 0; i < weights.length; i++) {
      weights[i] = random(0, 1);
    }
    c = c_;
  }

  // The inputs are PVectors (forces), so the sum is a PVector too.
  // No activation function: the sum IS the output steering force.
  PVector feedforward(PVector[] forces) {
    PVector sum = new PVector();
    for (int i = 0; i < weights.length; i++) {
      forces[i].mult(weights[i]);
      sum.add(forces[i]);
    }
    return sum;
  }

  // Reinforcement learning: the vehicle observes its own error (a vector),
  // and each weight is adjusted once for x and once for y
  void train(PVector[] forces, PVector error) {
    for (int i = 0; i < weights.length; i++) {
      weights[i] += c*error.x*forces[i].x;
      weights[i] += c*error.y*forces[i].y;
      // (Added, like the web version: keep the weights from 0 to 1)
      weights[i] = constrain(weights[i], 0, 1);
    }
  }
}
