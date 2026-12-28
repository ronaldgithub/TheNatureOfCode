// Example 5.13: Attraction/Repulsion
// The Nature of Code (1st edition), Chapter 5 Physics Libraries, section 5.20
//
// Run (from the repo root):
//   Invoke-Sketch 05_PhysicsLibraries\sketches\Example_5_13_AttractionRepulsion
//   & "C:\Program Files\Processing\Processing.exe" cli --sketch="05_PhysicsLibraries\sketches\Example_5_13_AttractionRepulsion" --run
//   or press Ctrl+Shift+B in VS Code with this file open
//
// A big black Attractor in the middle pulls all particles toward it, but
// every particle also pushes the others away a little. So they crowd around
// the attractor like a swarm without overlapping much (a collision-like
// effect, without collisions). Hold the mouse down to move the attractor.
// (The book shows the Particle and Attractor classes. The main tab is mine:
// 50 particles, a little drag so they settle, and the mouse control. The
// book draws the particles white; I use gray on white so you can see them.)
// Needs the toxiclibs library (Sketch > Import Library > Manage Libraries).

import toxi.physics2d.*;
import toxi.physics2d.behaviors.*;
import toxi.geom.*;

VerletPhysics2D physics;

Attractor attractor;
ArrayList<Particle> particles;

void setup() {
  size(640, 360);

  physics = new VerletPhysics2D();
  physics.setWorldBounds(new Rect(0, 0, width, height));
  // Drag slows every particle a little each step, so the swarm calms down
  physics.setDrag(0.01);

  particles = new ArrayList<Particle>();
  for (int i = 0; i < 50; i++) {
    Particle p = new Particle(new Vec2D(random(width), random(height)));
    particles.add(p);
    physics.addParticle(p);
  }

  // The attractor is NOT added to the physics world as a particle:
  // it only carries a behavior, so it never moves by itself
  attractor = new Attractor(new Vec2D(width/2, height/2));
}

void draw() {
  physics.update();
  background(255);

  if (mousePressed) {
    attractor.set(mouseX, mouseY);
  }

  attractor.display();
  for (Particle p : particles) {
    p.display();
  }
}
