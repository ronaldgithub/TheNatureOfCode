// Example 5.7: Spinning Windmill
// The Nature of Code (1st edition), Chapter 5 Physics Libraries, section 5.11
//
// Run (from the repo root):
//   Invoke-Sketch 05_PhysicsLibraries\sketches\Example_5_7_Windmill
//   & "C:\Program Files\Processing\Processing.exe" cli --sketch="05_PhysicsLibraries\sketches\Example_5_7_Windmill" --run
//   or press Ctrl+Shift+B in VS Code with this file open
//
// A windmill: a fixed post with a long blade on top, connected by a
// RevoluteJoint (a hinge) with a motor that spins the blade. Circles rain
// down and get knocked around. Press any key to turn the motor on or off.
// (The book shows the Windmill class; the Box with a "fixed" argument, the
// falling particles and this main tab follow the web version. As there,
// the blade sits 20 pixels above the post's center, at the post's top.)

import shiffman.box2d.*;
import org.jbox2d.common.*;
import org.jbox2d.dynamics.*;
import org.jbox2d.collision.shapes.*;
import org.jbox2d.dynamics.joints.*;

Box2DProcessing box2d;

Windmill windmill;
ArrayList<Particle> particles;

void setup() {
  size(640, 360);
  box2d = new Box2DProcessing(this);
  box2d.createWorld();

  windmill = new Windmill(width/2, 175);
  particles = new ArrayList<Particle>();
}

void draw() {
  background(255);
  box2d.step();

  if (random(1) < 0.1) {
    float sz = random(4, 8);
    particles.add(new Particle(random(width), 10, sz));
  }

  windmill.display();

  for (int i = particles.size()-1; i >= 0; i--) {
    Particle p = particles.get(i);
    p.display();
    if (p.done()) {
      particles.remove(i);
    }
  }
}

void keyPressed() {
  windmill.toggleMotor();
}
