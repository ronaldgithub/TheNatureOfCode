// Example 5.5: Multiple shapes on one body
// The Nature of Code (1st edition), Chapter 5 Physics Libraries, section 5.10
//
// Run (from the repo root):
//   Invoke-Sketch 05_PhysicsLibraries\sketches\Example_5_5_MultipleShapes
//   & "C:\Program Files\Processing\Processing.exe" cli --sketch="05_PhysicsLibraries\sketches\Example_5_5_MultipleShapes" --run
//   or press Ctrl+Shift+B in VS Code with this file open
//
// Click to drop a "lollipop": a thin rectangle with a circle on top, both
// attached to ONE body. It falls, tips over and rolls like one object.
// (The book shows the shape code; the main tab and the Boundary tab follow
// Example 5.2. The sizes w = 8, h = 24, r = 8 are from the web version.)

import shiffman.box2d.*;
import org.jbox2d.common.*;
import org.jbox2d.dynamics.*;
import org.jbox2d.collision.shapes.*;

Box2DProcessing box2d;

ArrayList<Boundary> boundaries;
ArrayList<Lollipop> pops;

void setup() {
  size(640, 360);
  box2d = new Box2DProcessing(this);
  box2d.createWorld();

  pops = new ArrayList<Lollipop>();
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

  for (int i = pops.size()-1; i >= 0; i--) {
    Lollipop s = pops.get(i);
    s.display();
    if (s.done()) {
      pops.remove(i);
    }
  }
}

void mousePressed() {
  pops.add(new Lollipop(mouseX, mouseY));
}
