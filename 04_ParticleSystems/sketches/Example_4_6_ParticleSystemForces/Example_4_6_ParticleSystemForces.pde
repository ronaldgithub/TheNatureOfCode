// Example 4.6: Particle system with forces
// The Nature of Code (1st edition), Chapter 4 Particle Systems, section 4.11
//
// Run (from the repo root):
//   Invoke-Sketch 04_ParticleSystems\sketches\Example_4_6_ParticleSystemForces
//   & "C:\Program Files\Processing\Processing.exe" cli --sketch="04_ParticleSystems\sketches\Example_4_6_ParticleSystemForces" --run
//   or press Ctrl+Shift+B in VS Code with this file open
//
// The fountain again, but the Particles now use applyForce() and force
// accumulation from Chapter 2. Gravity is applied to the whole system, and
// the system passes it on to every Particle.

import java.util.Iterator;

ParticleSystem ps;

void setup() {
  size(200, 200);
  smooth();
  ps = new ParticleSystem(new PVector(width/2, 50));
}

void draw() {
  background(100);

  // Apply a force to all particles
  PVector gravity = new PVector(0, 0.1);
  ps.applyForce(gravity);

  ps.addParticle();
  ps.run();
}
