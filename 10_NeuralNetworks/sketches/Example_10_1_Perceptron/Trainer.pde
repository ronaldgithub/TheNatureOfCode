// A training point: the inputs and the correct answer
class Trainer {
  float[] inputs;
  int answer;

  Trainer(float x, float y, int a) {
    inputs = new float[3];
    inputs[0] = x;
    inputs[1] = y;
    inputs[2] = 1;   // the bias input is always 1
    answer = a;
  }
}
