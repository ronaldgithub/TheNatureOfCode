class Pair {

  // Two objects that each have a Box2D body
  Particle p1;
  Particle p2;

  // Arbitrary rest length (pixels)
  float len = 32;

  Pair(float x, float y) {
    // Problems can result if the bodies start at exactly the same location
    p1 = new Particle(x, y, 8);
    p2 = new Particle(x+random(-1, 1), y+random(-1, 1), 8);

    // Making the joint!
    DistanceJointDef djd = new DistanceJointDef();
    // Which two bodies does it connect?
    djd.bodyA = p1.body;
    djd.bodyB = p2.body;
    // Rest length, converted to world units
    djd.length = box2d.scalarPixelsToWorld(len);
    // 0 and 0 = a rigid rod. Try frequencyHz 1..5 and dampingRatio 0..1
    // for a soft, springy connection.
    djd.frequencyHz = 0;
    djd.dampingRatio = 0;

    // Make the joint. Box2D returns a general Joint, so we cast it.
    // (We don't store it anywhere: for now that's OK.)
    DistanceJoint dj = (DistanceJoint) box2d.world.createJoint(djd);
  }

  void display() {
    Vec2 pos1 = box2d.getBodyPixelCoord(p1.body);
    Vec2 pos2 = box2d.getBodyPixelCoord(p2.body);
    stroke(0);
    line(pos1.x, pos1.y, pos2.x, pos2.y);

    p1.display();
    p2.display();
  }

  // Not in the book: remove the pair when both circles are gone
  boolean done() {
    if (p1.done() && p2.done()) {
      p1.killBody();
      p2.killBody();
      return true;
    }
    return false;
  }
}
