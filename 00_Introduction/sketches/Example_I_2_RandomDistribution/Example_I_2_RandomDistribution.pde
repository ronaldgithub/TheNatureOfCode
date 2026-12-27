// Example I.2: Random number distribution
// The Nature of Code (1st edition), Introduction, section I.3
//
// Run (from the repo root):
//   Invoke-Sketch 00_Introduction\sketches\Example_I_2_RandomDistribution
//   & "C:\Program Files\Processing\Processing.exe" cli --sketch="00_Introduction\sketches\Example_I_2_RandomDistribution" --run
//   or press Ctrl+Shift+B in VS Code with this file open
//
// Every frame one random number between 0 and 19 is picked, and its counter
// goes up by one. Each counter is drawn as a bar: the taller the bar, the more
// often that number was picked. Because random() gives a *uniform* distribution,
// all bars should grow to roughly the same height over time.

// An array to keep track of how often random numbers are picked
int[] randomCounts;

void setup() {
  size(640, 240);
  randomCounts = new int[20];   // 20 counters, all start at 0
}

void draw() {
  background(255);

  // Pick a random number and increase the count
  int index = int(random(randomCounts.length));   // 0 .. 19
  randomCounts[index]++;

  // Graphing the results
  stroke(0);
  fill(175);
  int w = width / randomCounts.length;   // width of one bar: 640 / 20 = 32 px
  for (int x = 0; x < randomCounts.length; x++) {
    // rect(left, top, width, height): bars grow upwards from the bottom
    rect(x * w, height - randomCounts[x], w - 1, randomCounts[x]);
  }
}
