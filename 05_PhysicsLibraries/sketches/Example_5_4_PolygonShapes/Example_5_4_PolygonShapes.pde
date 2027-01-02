// Example 5.4: Polygon shapes
// The Nature of Code (1st edition), Chapter 5 Physics Libraries, section 5.10
//
// Run (from the repo root):
//   Invoke-Sketch 05_PhysicsLibraries\sketches\Example_5_4_PolygonShapes
//   & "C:\Program Files\Processing\Processing.exe" cli --sketch="05_PhysicsLibraries\sketches\Example_5_4_PolygonShapes" --run
//   or press Ctrl+Shift+B in VS Code with this file open
//
// Click to drop an irregular four-sided shape. Box2D handles its collisions
// with the platforms and with the other shapes, tilting and rolling them.
// (The book shows the shape code; the main tab and the Boundary tab follow
// Example 5.2.)

import shiffman.box2d.*;
import org.jbox2d.common.*;
import org.jbox2d.dynamics.*;
import org.jbox2d.collision.shapes.*;

Box2DProcessing box2d;

ArrayList<Boundary> boundaries;
ArrayList<CustomShape> polygons;

void setup() {
  size(640, 360);
  box2d = new Box2DProcessing(this);
  box2d.createWorld();

  polygons = new ArrayList<CustomShape>();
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

  for (int i = polygons.size()-1; i >= 0; i--) {
    CustomShape s = polygons.get(i);
    s.display();
    if (s.done()) {
      polygons.remove(i);
    }
  }
}

void mousePressed() {
  polygons.add(new CustomShape(mouseX, mouseY));
}
