// Example 3.7: Oscillator objects
// The Nature of Code (1st edition), Chapter 3 Oscillation, section 3.7
//
// Run (from the repo root):
//   Invoke-Sketch 03_Oscillation\sketches\Example_3_7_Oscillators
//   & "C:\Program Files\Processing\Processing.exe" cli --sketch="03_Oscillation\sketches\Example_3_7_Oscillators" --run
//   or press Ctrl+Shift+B in VS Code with this file open
//
// Ten Oscillators, each swinging on both the x- and the y-axis with its own
// random speeds and amplitudes. See the Oscillator tab.
// (The book only shows the Oscillator class; this main tab is my own.)

Oscillator[] oscillators = new Oscillator[10];

void setup() {
  size(640, 360);
  for (int i = 0; i < oscillators.length; i++) {
    oscillators[i] = new Oscillator();
  }
}

void draw() {
  background(255);
  for (int i = 0; i < oscillators.length; i++) {
    oscillators[i].oscillate();
    oscillators[i].display();
  }
}
