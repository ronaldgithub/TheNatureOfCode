// Example 5.6: DistanceJoint
// The Nature of Code (1st edition), Chapter 5 Physics Libraries, section 5.11
//
// Run (from the repo root):
//   Invoke-Sketch 05_PhysicsLibraries\sketches\Example_5_6_DistanceJoint
//   & "C:\Program Files\Processing\Processing.exe" cli --sketch="05_PhysicsLibraries\sketches\Example_5_6_DistanceJoint" --run
//   or press Ctrl+Shift+B in VS Code with this file open
//
// Click to drop a Pair: two circles held at a fixed distance by a
// DistanceJoint (drawn as a line). They fall, bounce and roll together
// like a little dumbbell.
// (The book shows the Pair class; the main tab, the Particle tab and the
// Boundary tab follow the book's web version and Example 5.2.)

import shiffman.box2d.*;
import org.jbox2d.common.*;
import org.jbox2d.dynamics.*;
import org.jbox2d.collision.shapes.*;
import org.jbox2d.dynamics.joints.*;

Box2DProcessing box2d;

ArrayList<Boundary> boundaries;
ArrayList<Pair> pairs;

void setup() {
  size(640, 360);
  box2d = new Box2DProcessing(this);
  box2d.createWorld();

  pairs = new ArrayList<Pair>();
  boundaries = new ArrayList<Boundary>();
  boundaries.add(new Boundary(width/4, height-5, width/2-50, 10));
  boundaries.add(new Boundary(3*width/4, height-50, width/2-50, 10));
}

void draw() {
  background(255);
  box2d.step();

  for (Boundary wall : boundaries) {
    wall.display();
  }

  for (int i = pairs.size()-1; i >= 0; i--) {
    Pair s = pairs.get(i);
    s.display();
    if (s.done()) {
      pairs.remove(i);
    }
  }
}

void mousePressed() {
  pairs.add(new Pair(mouseX, mouseY));
}
