// Example 4.7: ParticleSystem with repeller
// The Nature of Code (1st edition), Chapter 4 Particle Systems, section 4.12
//
// Run (from the repo root):
//   Invoke-Sketch 04_ParticleSystems\sketches\Example_4_7_ParticleSystemRepeller
//   & "C:\Program Files\Processing\Processing.exe" cli --sketch="04_ParticleSystems\sketches\Example_4_7_ParticleSystemRepeller" --run
//   or press Ctrl+Shift+B in VS Code with this file open
//
// Example 4.6 plus a Repeller: a white circle just left of the fountain that
// pushes nearby particles away. Unlike gravity, the repelling force is
// different for every particle, so it is calculated per particle.
// (The Particle tab is the same as Example 4.6.)

import java.util.Iterator;

ParticleSystem ps;   // one ParticleSystem
Repeller repeller;   // one repeller

void setup() {
  size(200, 200);
  smooth();
  ps = new ParticleSystem(new PVector(width/2, 50));
  repeller = new Repeller(width/2-20, height/2);
}

void draw() {
  background(100);
  ps.addParticle();

  // A universal gravity
  PVector gravity = new PVector(0, 0.1);
  ps.applyForce(gravity);

  // Applying the repeller
  ps.applyRepeller(repeller);

  ps.run();
  repeller.display();
}
