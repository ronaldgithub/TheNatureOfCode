// Example 10.2: Perceptron steering
// The Nature of Code (1st edition), Chapter 10 Neural Networks, section 10.5
//
// Run (from the repo root):
//   Invoke-Sketch 10_NeuralNetworks\sketches\Example_10_2_PerceptronSteering
//   & "C:\Program Files\Processing\Processing.exe" cli --sketch="10_NeuralNetworks\sketches\Example_10_2_PerceptronSteering" --run
//   or press Ctrl+Shift+B in VS Code with this file open
//
// A vehicle with a "brain": a perceptron whose inputs are the steering
// forces toward 8 targets (the crosses). The brain weights and adds them
// up into one steering force. After every step it is trained with its
// distance to the center (the gray circle) as the error, so it learns
// which targets to follow to stay near the center. Click for new targets.
// (The book shows the Vehicle and the perceptron functions; the main tab
// and display are from the web version.)

Vehicle v;
PVector desired;              // where the vehicle wants to be
ArrayList<PVector> targets;

void setup() {
  size(640, 360);
  desired = new PVector(width/2, height/2);
  makeTargets();
  // One perceptron input per target
  v = new Vehicle(targets.size(), random(width), random(height));
}

void makeTargets() {
  targets = new ArrayList<PVector>();
  for (int i = 0; i < 8; i++) {
    targets.add(new PVector(random(width), random(height)));
  }
}

void draw() {
  background(255);

  // The center the vehicle should stay close to
  stroke(0);
  strokeWeight(2);
  fill(0, 100);
  ellipse(desired.x, desired.y, 36, 36);

  // The targets
  for (PVector target : targets) {
    noFill();
    stroke(0);
    strokeWeight(2);
    ellipse(target.x, target.y, 16, 16);
    line(target.x, target.y-16, target.x, target.y+16);
    line(target.x-16, target.y, target.x+16, target.y);
  }

  v.steer(targets);
  v.update();
  v.display();
}

void mousePressed() {
  makeTargets();
}
