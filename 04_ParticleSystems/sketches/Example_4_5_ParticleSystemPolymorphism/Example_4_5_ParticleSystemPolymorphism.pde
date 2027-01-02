// Example 4.5: Particle system inheritance and polymorphism
// The Nature of Code (1st edition), Chapter 4 Particle Systems, section 4.10
//
// Run (from the repo root):
//   Invoke-Sketch 04_ParticleSystems\sketches\Example_4_5_ParticleSystemPolymorphism
//   & "C:\Program Files\Processing\Processing.exe" cli --sketch="04_ParticleSystems\sketches\Example_4_5_ParticleSystemPolymorphism" --run
//   or press Ctrl+Shift+B in VS Code with this file open
//
// A fountain of two kinds of particles: round Particles and square Confetti
// that spin. Confetti extends Particle (inheritance), and both live in ONE
// ArrayList<Particle> (polymorphism). See the ParticleSystem and Confetti tabs.
// (The book doesn't print this main tab; it's the one from Example 4.3.)

import java.util.Iterator;

ParticleSystem ps;

void setup() {
  size(640, 360);
  ps = new ParticleSystem(new PVector(width/2, 50));
}

void draw() {
  background(255);
  ps.addParticle();
  ps.run();
}
