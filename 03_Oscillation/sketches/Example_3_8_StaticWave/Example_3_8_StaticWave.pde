// Example 3.8: Static wave drawn as a continuous line
// The Nature of Code (1st edition), Chapter 3 Oscillation, section 3.8
//
// Run (from the repo root):
//   Invoke-Sketch 03_Oscillation\sketches\Example_3_8_StaticWave
//   & "C:\Program Files\Processing\Processing.exe" cli --sketch="03_Oscillation\sketches\Example_3_8_StaticWave" --run
//   or press Ctrl+Shift+B in VS Code with this file open
//
// One sine wave across the window, drawn once. This is a "static mode"
// sketch: no setup() and no draw(), the code runs one time, top to bottom.

float angle = 0;
float angleVel = 0.2;
float amplitude = 100;   // not used: map() below sets the height instead

size(400, 200);
background(255);
smooth();

stroke(0);
strokeWeight(2);
noFill();

// With beginShape() and endShape() you call vertex()
// to set all the vertices (corner points) of your shape
beginShape();
for (int x = 0; x <= width; x += 5) {
  // map() instead of amplitude*sin(): sine's -1..1 becomes 0..height
  float y = map(sin(angle), -1, 1, 0, height);
  vertex(x, y);
  angle += angleVel;
}
endShape();
