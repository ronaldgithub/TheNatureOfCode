class Windmill {

  // Our "Windmill" is two boxes and one joint
  RevoluteJoint joint;
  Box box1;   // the blade (free to move)
  Box box2;   // the post (fixed)

  Windmill(float x, float y) {
    box1 = new Box(x, y-20, 120, 10, false);
    box2 = new Box(x, y, 10, 40, true);

    RevoluteJointDef rjd = new RevoluteJointDef();
    // The joint connects two bodies and is anchored
    // at the center of the first body (the blade)
    rjd.initialize(box1.body, box2.body, box1.body.getWorldCenter());

    // A motor!
    rjd.motorSpeed = PI*2;        // how fast (radians per second)
    rjd.maxMotorTorque = 1000.0;  // how powerful
    rjd.enableMotor = true;

    // Create the joint
    joint = (RevoluteJoint) box2d.world.createJoint(rjd);
  }

  // Turning the motor on or off
  void toggleMotor() {
    boolean motorstatus = joint.isMotorEnabled();
    joint.enableMotor(!motorstatus);
  }

  void display() {
    box2.display();
    box1.display();
  }
}
