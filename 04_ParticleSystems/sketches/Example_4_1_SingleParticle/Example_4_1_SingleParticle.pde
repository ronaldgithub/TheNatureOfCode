// Example 4.1: A single particle
// The Nature of Code (1st edition), Chapter 4 Particle Systems, section 4.2
//
// Run (from the repo root):
//   Invoke-Sketch 04_ParticleSystems\sketches\Example_4_1_SingleParticle
//   & "C:\Program Files\Processing\Processing.exe" cli --sketch="04_ParticleSystems\sketches\Example_4_1_SingleParticle" --run
//   or press Ctrl+Shift+B in VS Code with this file open
//
// One particle starts near the top, flies off in a random direction, falls
// with a little gravity and fades out. When it is dead, the console prints
// "Particle dead!" (every frame from then on).

Particle p;

void setup() {
  size(200, 200);
  p = new Particle(new PVector(width/2, 10));
  smooth();
}

void draw() {
  background(255);

  // Operating the single Particle
  p.run();
  if (p.isDead()) {
    println("Particle dead!");
  }
}
