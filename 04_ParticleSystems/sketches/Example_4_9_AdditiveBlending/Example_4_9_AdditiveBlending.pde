// Example 4.9: Additive blending
// The Nature of Code (1st edition), Chapter 4 Particle Systems, section 4.13
//
// Run (from the repo root):
//   Invoke-Sketch 04_ParticleSystems\sketches\Example_4_9_AdditiveBlending
//   & "C:\Program Files\Processing\Processing.exe" cli --sketch="04_ParticleSystems\sketches\Example_4_9_AdditiveBlending" --run
//   or press Ctrl+Shift+B in VS Code with this file open
//
// The smoke of Example 4.8, drawn with additive blending: where particles
// overlap, their colors are ADDED, so busy areas glow bright white.
// Needs the P2D renderer, and a dark background.
// (The book only shows setup() and blendMode(); the rest is Example 4.8
// with more particles per frame. The Particle and ParticleSystem tabs and
// data/texture.png are the same as Example 4.8.)

import java.util.Iterator;
import java.util.Random;

ParticleSystem ps;
PImage img;
Random generator;

void setup() {
  // Using the P2D renderer
  size(640, 360, P2D);
  generator = new Random();
  img = loadImage("texture.png");
  ps = new ParticleSystem(new PVector(width/2, height-75), img);
}

void draw() {
  // Additive blending
  blendMode(ADD);
  // The glow only works on a black (or dark) background
  background(0);

  float dx = map(mouseX, 0, width, -0.2, 0.2);
  PVector wind = new PVector(dx, 0);
  ps.applyForce(wind);
  ps.run();

  for (int i = 0; i < 5; i++) {
    ps.addParticle();
  }
}
