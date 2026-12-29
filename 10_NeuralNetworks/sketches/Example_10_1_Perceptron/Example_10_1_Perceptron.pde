// Example 10.1: The Perceptron
// The Nature of Code (1st edition), Chapter 10 Neural Networks, section 10.4
//
// Run (from the repo root):
//   Invoke-Sketch 10_NeuralNetworks\sketches\Example_10_1_Perceptron
//   & "C:\Program Files\Processing\Processing.exe" cli --sketch="10_NeuralNetworks\sketches\Example_10_1_Perceptron" --run
//   or press Ctrl+Shift+B in VS Code with this file open
//
// A perceptron learns to tell whether a point is above or below the line
// y = 2x + 1. Each frame it trains on one more of 2000 known points, and
// all points trained so far are drawn with its guess: black = -1, no fill
// = +1.
// Added from the web version: the real line (gray) and the line the
// perceptron currently "believes" in (black), so you can watch it learn.

Perceptron ptron;
Trainer[] training = new Trainer[2000];  // 2000 training points
int count = 0;

// The formula for a line
//
// Where y = 2x + 1 lies in the 400x400 window (screen coordinates).
// draw() uses translate(width/2, height/2), so x and y in f() run from
// -200 to 200 and o = screen (200,200) is (0,0) for f(). The line is
// steep (slope 2) and goes DOWN to the right, because y points down:
// it enters at the top at x ~ 100 and leaves at the bottom at x ~ 300.
//
//   (0,0)                               (400,0)
//   +-----------------------------------------+
//   |          \                              |
//   |           \                             |
//   |            \                            |
//   |             \                           |
//   |              \                          |
//   |               \        black: -1        |
//   |                \                        |
//   |                 \                       |
//   |                  \                      |
//   |                   \                     |
//   |                    o                    |
//   |                     \                   |
//   |                      \                  |
//   |                       \                 |
//   |                        \                |
//   |    open: +1             \               |
//   |                          \              |
//   |                           \             |
//   |                            \            |
//   |                             \           |
//   |                              \          |
//   +-----------------------------------------+
//   (0,400)                           (400,400)
//
// black: -1 = y < f(x) (above the line on screen), open: +1 = below it.
float f(float x) {
  return 2*x+1;
}

void setup() {
  size(400, 400);
  frameRate(5);                // default is 60: slow, so you can watch each step
  ptron = new Perceptron(3);   // 3 inputs: x, y and the bias

  // Make 2000 training points with the correct answer
  for (int i = 0; i < training.length; i++) {
    float x = random(-width/2, width/2);
    float y = random(-height/2, height/2);
    int answer = 1;
    if (y < f(x)) answer = -1;
    training[i] = new Trainer(x, y, answer);
    // Five made-up examples of what ends up in training[]:
    //
    //   i  |    x    |    y    | f(x) = 2x+1 | y < f(x)? | answer | inputs
    //   ---+---------+---------+-------------+-----------+--------+-----------------------
    //   0  |   37.5  |  -82.1  |     76.0    |    yes    |   -1   | {  37.5,  -82.1, 1 }
    //   1  | -120.4  |   30.2  |   -239.8    |    no     |   +1   | {-120.4,   30.2, 1 }
    //   2  |   81.9  |  170.6  |    164.8    |    no     |   +1   | {  81.9,  170.6, 1 }
    //   3  |  -61.3  | -190.7  |   -121.6    |    yes    |   -1   | { -61.3, -190.7, 1 }
    //   4  |    0.0  |    0.0  |      1.0    |    yes    |   -1   | {   0.0,    0.0, 1 }
    //
    // inputs[2] is always 1: the bias (see Trainer.pde). Row 2 lies just
    // below the line on screen (170.6 vs 164.8), a "hard" point. Row 4 is
    // the origin: without the bias the weighted sum there is always 0.
  }
}

void draw() {
  background(255);
  translate(width/2, height/2);   // (0,0) is in the middle

  // Train on one point per frame, so we can watch it learn
  ptron.train(training[count].inputs, training[count].answer);
  count = (count + 1) % training.length;

  // The real line (gray)
  stroke(175);
  strokeWeight(2);
  line(-width/2, f(-width/2), width/2, f(width/2));

  // The perceptron's line (black): where w0*x + w1*y + w2 = 0,
  // so y = -(w2 + w0*x) / w1
  float[] w = ptron.getWeights();
  float x1 = -width/2;
  float x2 =  width/2;
  float y1 = -(w[2] + w[0]*x1) / w[1];
  float y2 = -(w[2] + w[0]*x2) / w[1];
  stroke(0);
  line(x1, y1, x2, y2);

  // All points trained so far, with the perceptron's guess
  strokeWeight(1);
  for (int i = 0; i < count; i++) {
    stroke(0);
    int guess = ptron.feedforward(training[i].inputs);
    // No fill for +1, black for -1
    if (guess > 0) noFill();
    else           fill(0);
    ellipse(training[i].inputs[0], training[i].inputs[1], 8, 8);
  }

  // Loop counter in the bottom left. We are still translated, so the
  // bottom-left corner is (-width/2, height/2).
  fill(0);
  textSize(16);
  text("[" + frameCount + "]", -width/2 + 5, height/2 - 5);
}
