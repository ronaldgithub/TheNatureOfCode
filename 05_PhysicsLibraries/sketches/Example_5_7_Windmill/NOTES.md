# Example 5.7: Spinning Windmill

Book: *The Nature of Code* (1st ed.), Chapter 5 Physics Libraries, 5.11 Feeling Attached: Box2D Joints (PhysicsLibraries.pdf, pages 38-41).
Files: [Example_5_7_Windmill.pde](Example_5_7_Windmill.pde) (main), [Windmill.pde](Windmill.pde), [Box.pde](Box.pde), [Particle.pde](Particle.pde).

```powershell
Invoke-Sketch 05_PhysicsLibraries\sketches\Example_5_7_Windmill
```

## What it does

In the middle, a short fixed post with a long blade on top that **spins** on its own. Small circles rain down; the blade swats them away. **Press any key** to switch the motor off: the blade slows down and gets pushed around by the falling circles. Press again to switch it back on.

(The book shows the Windmill class. The Box with a "fixed" argument, the falling particles and the main tab follow the web version. The book puts both boxes at the same spot; as in the web version, the blade sits 20 pixels higher, on top of the post.)

## The RevoluteJoint: a hinge

Two bodies share **one anchor point** and can rotate around it:

```java
RevoluteJointDef rjd = new RevoluteJointDef();
rjd.initialize(box1.body, box2.body, box1.body.getWorldCenter());
```

The arguments: body A, body B, and the anchor (here the blade's center). Here the post (box2) is STATIC, so only the blade turns.

## A motor

```java
rjd.enableMotor = true;
rjd.motorSpeed = PI*2;        // radians per second: one turn per second
rjd.maxMotorTorque = 1000.0;  // how strong (can it push heavy things?)
```

You can also limit the angle:

```java
rjd.enableLimit = true;
rjd.lowerAngle = -PI/8;
rjd.upperAngle = PI/8;
```

**Toggling while running:** we keep a reference to the joint, so we can change it later:

```java
boolean motorstatus = joint.isMotorEnabled();
joint.enableMotor(!motorstatus);
```

(Connected bodies don't collide with each other by default, so the blade can overlap the post.)

## Key idea

**RevoluteJoint = a hinge at one anchor point. It can have a motor (speed + torque) and angle limits.**

## Things to try

- `motorSpeed = -PI` (the other way, slower).
- `maxMotorTorque = 10`. Can the motor still keep up when circles land on the blade?
- Make the post DYNAMIC too (`false`). What happens?
- Add angle limits so it becomes a wiper.

## Related exercise (do it yourself!)

- **Exercise 5.7:** a car with revolute joints for the wheels and motors so it drives by itself. Use a ChainShape for the road.
