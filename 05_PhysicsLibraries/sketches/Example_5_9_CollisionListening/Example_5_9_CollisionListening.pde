// Example 5.9: CollisionListening
// The Nature of Code (1st edition), Chapter 5 Physics Libraries, section 5.13
//
// Run (from the repo root):
//   Invoke-Sketch 05_PhysicsLibraries\sketches\Example_5_9_CollisionListening
//   & "C:\Program Files\Processing\Processing.exe" cli --sketch="05_PhysicsLibraries\sketches\Example_5_9_CollisionListening" --run
//   or press Ctrl+Shift+B in VS Code with this file open
//
// Gray circles rain down onto a floor and pile up. Whenever two circles
// touch, both turn red: beginContact() is called by Box2D on every
// collision, and we find out which objects collided.
// (The book shows the Particle constructor and beginContact(); the rest
// follows the web version.)

import shiffman.box2d.*;
import org.jbox2d.common.*;
import org.jbox2d.dynamics.*;
import org.jbox2d.collision.shapes.*;
import org.jbox2d.dynamics.contacts.*;

Box2DProcessing box2d;

ArrayList<Particle> particles;
Boundary wall;

void setup() {
  size(400, 300);
  box2d = new Box2DProcessing(this);
  box2d.createWorld();

  // Add this line if you want to listen for collisions
  box2d.listenForCollisions();

  particles = new ArrayList<Particle>();
  wall = new Boundary(width/2, height-5, width, 10);
}

void draw() {
  background(255);

  if (random(1) < 0.1) {
    float sz = random(4, 8);
    particles.add(new Particle(random(width), 20, sz));
  }

  box2d.step();

  for (int i = particles.size()-1; i >= 0; i--) {
    Particle p = particles.get(i);
    p.display();
    if (p.done()) {
      particles.remove(i);
    }
  }

  wall.display();
}

// Called by Box2D whenever two shapes first touch,
// just like mousePressed() is called when the mouse is pressed
void beginContact(Contact cp) {
  // Step 1: which two fixtures collided?
  Fixture f1 = cp.getFixtureA();
  Fixture f2 = cp.getFixtureB();
  // Step 2: which bodies are they attached to?
  Body b1 = f1.getBody();
  Body b2 = f2.getBody();
  // Step 3: which of OUR objects belong to those bodies? (setUserData)
  Object o1 = b1.getUserData();
  Object o2 = b2.getUserData();

  // It could also be the Boundary, so check what kind of object it is
  if (o1.getClass() == Particle.class && o2.getClass() == Particle.class) {
    // Box2D doesn't know these are Particles, so we cast them
    Particle p1 = (Particle) o1;
    Particle p2 = (Particle) o2;
    p1.change();
    p2.change();
  }
}

// Called when two shapes stop touching
void endContact(Contact cp) {
}
