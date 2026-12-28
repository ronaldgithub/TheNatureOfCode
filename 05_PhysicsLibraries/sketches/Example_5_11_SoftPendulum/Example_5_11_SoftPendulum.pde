// Example 5.11: Soft swinging pendulum
// The Nature of Code (1st edition), Chapter 5 Physics Libraries, section 5.18
//
// Run (from the repo root):
//   Invoke-Sketch 05_PhysicsLibraries\sketches\Example_5_11_SoftPendulum
//   & "C:\Program Files\Processing\Processing.exe" cli --sketch="05_PhysicsLibraries\sketches\Example_5_11_SoftPendulum" --run
//   or press Ctrl+Shift+B in VS Code with this file open
//
// A string of 20 particles connected by springs, hanging from a locked
// first particle. It starts horizontal, falls and swings like a soft
// pendulum, with a ball at the end. Hold the mouse down to drag the ball.
// (The book shows the pieces; the full sketch follows the chapter download.
// The string starts at the middle of the window and goes to the right.)
// Needs the toxiclibs library (Sketch > Import Library > Manage Libraries).

import toxi.physics2d.*;
import toxi.physics2d.behaviors.*;
import toxi.geom.*;

VerletPhysics2D physics;

// Our own list of the particles in the string
// (a bit redundant: the physics world keeps a list too)
ArrayList<Particle> particles;

float len = 10;        // rest length of each spring
int numPoints = 20;    // how many particles
float strength = 0.2;  // how stiff the springs are

void setup() {
  size(640, 360);

  physics = new VerletPhysics2D();
  physics.addBehavior(new GravityBehavior2D(new Vec2D(0, 0.1)));
  physics.setWorldBounds(new Rect(0, 0, width, height));

  particles = new ArrayList<Particle>();
  for (int i = 0; i < numPoints; i++) {
    // Spacing them out along the x-axis, len pixels apart
    Particle particle = new Particle(new Vec2D(width/2 + i*len, 10));
    // Add the particle to the physics world AND to our list
    physics.addParticle(particle);
    particles.add(particle);

    // Connect particle i to particle i-1 (except the first one)
    if (i != 0) {
      Particle previous = particles.get(i-1);
      VerletSpring2D spring = new VerletSpring2D(particle, previous, len, strength);
      physics.addSpring(spring);
    }
  }

  // Hang the string from a fixed point: lock the first particle
  Particle head = particles.get(0);
  head.lock();
}

void draw() {
  physics.update();
  background(255);

  Particle tail = particles.get(numPoints-1);

  // Drag the tail with the mouse (lock, move, unlock, as in Example 5.10)
  if (mousePressed) {
    tail.lock();
    tail.x = mouseX;
    tail.y = mouseY;
    tail.unlock();
  }

  // Each particle is one point in the line
  stroke(0);
  noFill();
  beginShape();
  for (Particle p : particles) {
    vertex(p.x, p.y);
  }
  endShape();

  // The last particle is drawn as a circle: the pendulum's bob
  tail.display();
}
