// Example 5.3: ChainShape with three hard-coded vertices
// The Nature of Code (1st edition), Chapter 5 Physics Libraries, section 5.9
//
// Run (from the repo root):
//   Invoke-Sketch 05_PhysicsLibraries\sketches\Example_5_3_ChainShape
//   & "C:\Program Files\Processing\Processing.exe" cli --sketch="05_PhysicsLibraries\sketches\Example_5_3_ChainShape" --run
//   or press Ctrl+Shift+B in VS Code with this file open
//
// A fixed surface made of three points: flat on the left, a slope up on the
// right. Hold the mouse down to drop boxes on it; they slide down the slope.
// (The book's main tab only shows the Surface. The falling boxes are added
// so you can see the surface working; the Box tab is the same as Example 5.2.)

import shiffman.box2d.*;
import org.jbox2d.common.*;
import org.jbox2d.dynamics.*;
import org.jbox2d.collision.shapes.*;

Box2DProcessing box2d;
Surface surface;
ArrayList<Box> boxes;

void setup() {
  size(500, 300);
  box2d = new Box2DProcessing(this);
  box2d.createWorld();

  // Make a Surface object
  surface = new Surface();
  boxes = new ArrayList<Box>();
}

void draw() {
  box2d.step();
  background(255);

  if (mousePressed) {
    boxes.add(new Box(mouseX, mouseY));
  }

  // Draw the Surface
  surface.display();

  for (int i = boxes.size()-1; i >= 0; i--) {
    Box b = boxes.get(i);
    b.display();
    if (b.done()) {
      boxes.remove(i);
    }
  }
}
