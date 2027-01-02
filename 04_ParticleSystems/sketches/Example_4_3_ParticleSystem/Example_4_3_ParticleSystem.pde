// Example 4.3: Simple Single Particle System
// The Nature of Code (1st edition), Chapter 4 Particle Systems, section 4.4
//
// Run (from the repo root):
//   Invoke-Sketch 04_ParticleSystems\sketches\Example_4_3_ParticleSystem
//   & "C:\Program Files\Processing\Processing.exe" cli --sketch="04_ParticleSystems\sketches\Example_4_3_ParticleSystem" --run
//   or press Ctrl+Shift+B in VS Code with this file open
//
// The same fountain as Example 4.2, but the ArrayList and its loop now live
// in a ParticleSystem class. The main tab only talks to the system.
// (The book writes new ParticleSystem(1, ...), which doesn't match the
// constructor; I left out the 1. The Particle tab is the same as Example 4.1.)

import java.util.Iterator;

ParticleSystem ps;

void setup() {
  size(200, 200);
  ps = new ParticleSystem(new PVector(width/2, 50));
}

void draw() {
  background(255);
  ps.run();
  ps.addParticle();
}
