// Example 4.4: System of systems
// The Nature of Code (1st edition), Chapter 4 Particle Systems, section 4.5
//
// Run (from the repo root):
//   Invoke-Sketch 04_ParticleSystems\sketches\Example_4_4_SystemOfSystems
//   & "C:\Program Files\Processing\Processing.exe" cli --sketch="04_ParticleSystems\sketches\Example_4_4_SystemOfSystems" --run
//   or press Ctrl+Shift+B in VS Code with this file open
//
// Starts empty. Every mouse click creates a new ParticleSystem (a fountain)
// at the mouse, and all of them keep running: an ArrayList of
// ParticleSystems, each holding an ArrayList of Particles.
// (The Particle and ParticleSystem tabs are the same as Example 4.3.)

import java.util.Iterator;

// This time the type of thing in the ArrayList is a ParticleSystem itself!
ArrayList<ParticleSystem> systems;

void setup() {
  size(600, 200);
  systems = new ArrayList<ParticleSystem>();
}

void mousePressed() {
  systems.add(new ParticleSystem(new PVector(mouseX, mouseY)));
}

void draw() {
  background(255);
  // We aren't deleting systems, so we can use the enhanced for loop!
  for (ParticleSystem ps : systems) {
    ps.run();
    ps.addParticle();
  }
}
