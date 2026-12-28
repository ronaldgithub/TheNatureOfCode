// Example 5.2: Falling boxes hitting boundaries
// The Nature of Code (1st edition), Chapter 5 Physics Libraries, section 5.7 and 5.8
//
// Run (from the repo root):
//   Invoke-Sketch 05_PhysicsLibraries\sketches\Example_5_2_BoxesBoundaries
//   & "C:\Program Files\Processing\Processing.exe" cli --sketch="05_PhysicsLibraries\sketches\Example_5_2_BoxesBoundaries" --run
//   or press Ctrl+Shift+B in VS Code with this file open
//
// Example 5.1, but now Box2D does the physics. Hold the mouse down: boxes
// appear, fall with gravity, tumble onto two fixed black platforms and pile
// up. Boxes that fall off the window are removed.
// (The book's PBox2D helper is now called Box2DProcessing, from the
// "Box2D for Processing" library. The book shows the Box and Boundary
// classes; the main tab follows the book's web version.)

import shiffman.box2d.*;
import org.jbox2d.common.*;
import org.jbox2d.dynamics.*;
import org.jbox2d.collision.shapes.*;

// A reference to our Box2D world
Box2DProcessing box2d;

ArrayList<Boundary> boundaries;
ArrayList<Box> boxes;

void setup() {
  size(640, 360);

  // Initialize Box2D physics and create the world
  box2d = new Box2DProcessing(this);
  box2d.createWorld();
  // (Default gravity is (0, -10): in Box2D, up is positive y)

  boxes = new ArrayList<Box>();
  boundaries = new ArrayList<Boundary>();
  boundaries.add(new Boundary(width/4, height-5, width/2-50, 10));
  boundaries.add(new Boundary(3*width/4, height-50, width/2-50, 10));
}

void draw() {
  background(255);

  // We must always step through time!
  box2d.step();

  if (mousePressed) {
    boxes.add(new Box(mouseX, mouseY));
  }

  for (Boundary wall : boundaries) {
    wall.display();
  }

  // Backwards, because we remove boxes (Chapter 4)
  for (int i = boxes.size()-1; i >= 0; i--) {
    Box b = boxes.get(i);
    b.display();
    if (b.done()) {
      boxes.remove(i);
    }
  }
}
