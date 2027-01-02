// Example 5.8: MouseJoint demonstration
// The Nature of Code (1st edition), Chapter 5 Physics Libraries, section 5.11
//
// Run (from the repo root):
//   Invoke-Sketch 05_PhysicsLibraries\sketches\Example_5_8_MouseJoint
//   & "C:\Program Files\Processing\Processing.exe" cli --sketch="05_PhysicsLibraries\sketches\Example_5_8_MouseJoint" --run
//   or press Ctrl+Shift+B in VS Code with this file open
//
// One box in a walled room. Click ON the box and drag: a MouseJoint pulls
// it toward the mouse like a rubber band (the line), and the box swings and
// bumps against the walls. Release to let go.
// (The book shows this main tab; the Box and Spring classes follow the web
// version. I added walls so the box can't fall out of the window.)

import shiffman.box2d.*;
import org.jbox2d.common.*;
import org.jbox2d.dynamics.*;
import org.jbox2d.collision.shapes.*;
import org.jbox2d.dynamics.joints.*;

Box2DProcessing box2d;

Box box;                         // one Box
Spring spring;                   // object to manage the MouseJoint
ArrayList<Boundary> boundaries;  // floor and walls

void setup() {
  size(400, 300);
  box2d = new Box2DProcessing(this);
  box2d.createWorld();

  box = new Box(width/2, height/2);
  // The MouseJoint is really null until we click the mouse
  spring = new Spring();

  boundaries = new ArrayList<Boundary>();
  boundaries.add(new Boundary(width/2, height-5, width, 10));   // floor
  boundaries.add(new Boundary(width/2, 5, width, 10));          // ceiling
  boundaries.add(new Boundary(5, height/2, 10, height));        // left
  boundaries.add(new Boundary(width-5, height/2, 10, height));  // right
}

void mousePressed() {
  // Was the mouse clicked inside the Box?
  if (box.contains(mouseX, mouseY)) {
    // If so, attach the MouseJoint
    spring.bind(mouseX, mouseY, box);
  }
}

void mouseReleased() {
  // When the mouse is released, we're done with the MouseJoint
  spring.destroy();
}

void draw() {
  background(255);
  box2d.step();

  // We must always update the MouseJoint's target
  spring.update(mouseX, mouseY);

  for (Boundary wall : boundaries) {
    wall.display();
  }
  box.display();
  spring.display();
}
