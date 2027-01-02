class Perceptron {
  float[] weights;   // one weight per input
  float c = 0.01;    // the learning constant

  Perceptron(int n) {
    weights = new float[n];
    // Weights start off random
    for (int i = 0; i < weights.length; i++) {
      weights[i] = random(-1, 1);
    }
  }

  // Guess: the weighted sum of the inputs, through the activation function
  int feedforward(float[] inputs) {
    float sum = 0;
    for (int i = 0; i < weights.length; i++) {
      sum += inputs[i]*weights[i];
    }
    return activate(sum);
  }

  // The activation function: the sign of the sum
  int activate(float sum) {
    if (sum > 0) return 1;
    else return -1;
  }

  // Supervised learning: adjust the weights by the error
  void train(float[] inputs, int desired) {
    int guess = feedforward(inputs);
    float error = desired - guess;          // -2, 0 or +2
    for (int i = 0; i < weights.length; i++) {
      weights[i] += c * error * inputs[i];  // new weight = weight + error * input * c
    }
  }

  // (Added: to draw the perceptron's line)
  float[] getWeights() {
    return weights;
  }
}
