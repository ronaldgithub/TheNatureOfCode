// Example 5.10: Simple Spring with toxiclibs
// The Nature of Code (1st edition), Chapter 5 Physics Libraries, section 5.15 to 5.17
//
// Run (from the repo root):
//   Invoke-Sketch 05_PhysicsLibraries\sketches\Example_5_10_SimpleSpring
//   & "C:\Program Files\Processing\Processing.exe" cli --sketch="05_PhysicsLibraries\sketches\Example_5_10_SimpleSpring" --run
//   or press Ctrl+Shift+B in VS Code with this file open
//
// Two particles and one spring. The top particle is locked in place, the
// bottom one hangs, bounces and swings on the spring. Hold the mouse down to
// drag the bottom particle around; let go and it springs back.
// Almost the same as Example 3.11, but toxiclibs does the physics.
// Needs the toxiclibs library (Sketch > Import Library > Manage Libraries).

import toxi.physics2d.*;
import toxi.physics2d.behaviors.*;
import toxi.geom.*;

VerletPhysics2D physics;

Particle p1;
Particle p2;

void setup() {
  size(200, 200);

  // Creating a physics world
  physics = new VerletPhysics2D();
  // (The book writes GravityBehavior; the 2D version is GravityBehavior2D)
  physics.addBehavior(new GravityBehavior2D(new Vec2D(0, 0.5)));
  // Hard edges: nothing can leave the window
  physics.setWorldBounds(new Rect(0, 0, width, height));

  // Creating two Particles (in pixels: no conversions needed!)
  p1 = new Particle(new Vec2D(100, 20));
  p2 = new Particle(new Vec2D(100, 180));
  // Locking Particle 1 in place
  p1.lock();

  // Creating one Spring: particle, particle, rest length, strength
  VerletSpring2D spring = new VerletSpring2D(p1, p2, 80, 0.01);

  // Must add everything to the world
  physics.addParticle(p1);
  physics.addParticle(p2);
  physics.addSpring(spring);
}

void draw() {
  // Must update the physics (like Box2D's step())
  physics.update();

  background(255);

  // Drawing everything
  stroke(0);
  line(p1.x, p1.y, p2.x, p2.y);
  p1.display();
  p2.display();

  // Moving a Particle according to the mouse:
  // first lock it, then set x and y, then unlock it
  if (mousePressed) {
    p2.lock();
    p2.x = mouseX;
    p2.y = mouseY;
    p2.unlock();
  }
}
