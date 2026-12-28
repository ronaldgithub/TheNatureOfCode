// Example 5.12: Cluster
// The Nature of Code (1st edition), Chapter 5 Physics Libraries, section 5.19
//
// Run (from the repo root):
//   Invoke-Sketch 05_PhysicsLibraries\sketches\Example_5_12_Cluster
//   & "C:\Program Files\Processing\Processing.exe" cli --sketch="05_PhysicsLibraries\sketches\Example_5_12_Cluster" --run
//   or press Ctrl+Shift+B in VS Code with this file open
//
// A force-directed graph: 8 nodes start almost on top of each other in the
// center. Every node is connected to every other node by a spring with rest
// length 100, so they push apart and wobble into a balanced shape by
// themselves. (Run it again to see a different starting jumble.)
// (The book leaves display() to you; mine also draws the springs as thin
// gray lines.)
// Needs the toxiclibs library (Sketch > Import Library > Manage Libraries).

import toxi.geom.*;
import toxi.physics2d.*;

VerletPhysics2D physics;
Cluster cluster;

void setup() {
  size(300, 300);
  physics = new VerletPhysics2D();
  // Make a cluster: 8 nodes, rest length 100, around the center
  cluster = new Cluster(8, 100, new Vec2D(width/2, height/2));
}

void draw() {
  physics.update();
  background(255);
  // Draw the cluster
  cluster.display();
}
