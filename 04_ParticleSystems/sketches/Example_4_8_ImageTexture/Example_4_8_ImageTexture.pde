// Example 4.8: Image texture particle system
// The Nature of Code (1st edition), Chapter 4 Particle Systems, section 4.13
//
// Run (from the repo root):
//   Invoke-Sketch 04_ParticleSystems\sketches\Example_4_8_ImageTexture
//   & "C:\Program Files\Processing\Processing.exe" cli --sketch="04_ParticleSystems\sketches\Example_4_8_ImageTexture" --run
//   or press Ctrl+Shift+B in VS Code with this file open
//
// Smoke: every particle is drawn as a soft, see-through white blob (an image,
// data/texture.png) instead of a circle. Particles start with Gaussian
// velocities, and the mouse's x position sets a wind to the left or right.
// (The book only shows pieces; the Particle and ParticleSystem tabs follow
// the earlier examples. texture.png was generated for this repo: a white
// radial gradient that fades to transparent.)

import java.util.Iterator;
import java.util.Random;

ParticleSystem ps;
PImage img;
Random generator;   // for Gaussian random numbers (see Example I.4)

void setup() {
  size(640, 360);
  generator = new Random();
  // Load the PNG once (it lives in the sketch's data folder)
  img = loadImage("texture.png");
  ps = new ParticleSystem(new PVector(width/2, height-75), img);
}

void draw() {
  background(0);

  // Wind force points towards mouseX
  float dx = map(mouseX, 0, width, -0.2, 0.2);
  PVector wind = new PVector(dx, 0);
  ps.applyForce(wind);
  ps.run();

  // Two particles are added each cycle through draw()
  for (int i = 0; i < 2; i++) {
    ps.addParticle();
  }
}
