// Manages the MouseJoint that drags the Box around (drawn as a line)
class Spring {

  MouseJoint mouseJoint;

  Spring() {
    // At first it doesn't exist
    mouseJoint = null;
  }

  // If it exists, move its target to the mouse
  void update(float x, float y) {
    if (mouseJoint != null) {
      // Always convert to world coordinates!
      Vec2 mouseWorld = box2d.coordPixelsToWorld(x, y);
      mouseJoint.setTarget(mouseWorld);
    }
  }

  void display() {
    if (mouseJoint != null) {
      // The two anchor points: on the box, and the target
      Vec2 v1 = new Vec2(0, 0);
      mouseJoint.getAnchorA(v1);
      Vec2 v2 = new Vec2(0, 0);
      mouseJoint.getAnchorB(v2);
      v1 = box2d.coordWorldToPixels(v1);
      v2 = box2d.coordWorldToPixels(v2);
      stroke(0);
      line(v1.x, v1.y, v2.x, v2.y);
    }
  }

  // Attach the joint to the box, with the target at (x, y)
  void bind(float x, float y, Box box) {
    // Just like before, define the joint
    MouseJointDef md = new MouseJointDef();
    // Body A is the "ground": think of it as the window itself
    md.bodyA = box2d.getGroundBody();
    // Body B is the box's body
    md.bodyB = box.body;
    // The target: the mouse, in world coordinates
    md.target.set(box2d.coordPixelsToWorld(x, y));
    // How strong and how springy
    md.maxForce = 1000.0 * box.body.m_mass;
    md.frequencyHz = 5.0;
    md.dampingRatio = 0.9;

    // Create the joint
    mouseJoint = (MouseJoint) box2d.world.createJoint(md);
  }

  // Remove the joint when the mouse is released
  void destroy() {
    if (mouseJoint != null) {
      box2d.world.destroyJoint(mouseJoint);
      mouseJoint = null;
    }
  }
}
