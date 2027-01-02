// Sketch: Monte Carlo (accept-reject) distribution
// The Nature of Code (1st edition), Introduction, section I.5
// (The book has no numbered example here, only the montecarlo() function.
//  This sketch puts it into the bar graph of Example I.2 so you can see it.)
//
// Run (from the repo root):
//   Invoke-Sketch 00_Introduction\sketches\Sketch_MonteCarloDistribution
//   & "C:\Program Files\Processing\Processing.exe" cli --sketch="00_Introduction\sketches\Sketch_MonteCarloDistribution" --run
//   or press Ctrl+Shift+B in VS Code with this file open
//
// Every frame montecarlo() picks a number between 0 and 1, where higher numbers
// are more likely (probability = the number itself). Its bar goes up by one.
// Instead of the flat bars of Example I.2, the bars grow into a ramp.

// An array to keep track of how often random numbers are picked
int[] randomCounts;

void setup() {
  size(640, 240);
  randomCounts = new int[20];   // 20 counters, all start at 0
}

void draw() {
  background(255);

  // Pick a number with the custom distribution (0.0 .. 1.0) and turn it
  // into a bar index 0 .. 19
  float r = montecarlo();
  int index = int(r * randomCounts.length);
  randomCounts[index]++;

  // Graphing the results (same as Example I.2)
  stroke(0);
  fill(175);
  int w = width / randomCounts.length;
  for (int x = 0; x < randomCounts.length; x++) {
    rect(x * w, height - randomCounts[x], w - 1, randomCounts[x]);
  }
}

// From the book, section I.5: the accept-reject (Monte Carlo) method.
// Returns a value between 0 and 1; the higher the value, the more likely.
float montecarlo() {
  // We do this "forever" until we find a qualifying random value
  while (true) {
    float r1 = random(1);          // pick a random value
    float probability = r1;        // assign a probability: P = R1
    float r2 = random(1);          // pick a second random value

    if (r2 < probability) {        // does it qualify? If so, we're done!
      return r1;
    }
    // otherwise: throw r1 away and try again
  }
}
