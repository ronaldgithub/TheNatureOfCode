// Example 3.9: The Wave
// The Nature of Code (1st edition), Chapter 3 Oscillation, section 3.8
//
// Run (from the repo root):
//   Invoke-Sketch 03_Oscillation\sketches\Example_3_9_Wave
//   & "C:\Program Files\Processing\Processing.exe" cli --sketch="03_Oscillation\sketches\Example_3_9_Wave" --run
//   or press Ctrl+Shift+B in VS Code with this file open
//
// A row of see-through circles that forms a moving sine wave. Each frame the
// wave starts at a slightly larger angle (startAngle), so it rolls along.

float startAngle = 0;
float angleVel = 0.1;

void setup() {
  size(400, 200);
}

void draw() {
  background(255);

  // To move the wave, we start at a different angle each frame
  startAngle += 0.02;
  float angle = startAngle;

  for (int x = 0; x <= width; x += 24) {
    float y = map(sin(angle), -1, 1, 0, height);
    stroke(0);
    fill(0, 50);
    ellipse(x, y, 48, 48);
    angle += angleVel;
  }
}
