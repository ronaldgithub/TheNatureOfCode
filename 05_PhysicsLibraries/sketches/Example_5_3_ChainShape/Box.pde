// A Box no longer keeps its own location: a Box2D body does that
class Box {

  // Instead of location, velocity and acceleration:
  // a reference to a Box2D body
  Body body;
  float w;
  float h;

  Box(float x, float y) {
    w = 16;
    h = 16;

    // Step 1: Define the body
    BodyDef bd = new BodyDef();
    bd.type = BodyType.DYNAMIC;
    // Step 2: Configure it (always convert pixels to world coordinates!)
    bd.position.set(box2d.coordPixelsToWorld(x, y));
    // Step 3: Create the body
    body = box2d.createBody(bd);

    // Define the shape. Box2D measures a box from the center to the edge,
    // so it wants HALF of the width and height.
    PolygonShape ps = new PolygonShape();
    float box2dW = box2d.scalarPixelsToWorld(w/2);
    float box2dH = box2d.scalarPixelsToWorld(h/2);
    ps.setAsBox(box2dW, box2dH);

    // A fixture attaches the shape to the body, with physics parameters
    FixtureDef fd = new FixtureDef();
    fd.shape = ps;
    fd.density = 1;
    fd.friction = 0.3;
    fd.restitution = 0.5;   // bounciness
    body.createFixture(fd);
  }

  void display() {
    // Ask Box2D where the body is (in pixels) and how it's rotated
    Vec2 pos = box2d.getBodyPixelCoord(body);
    float a = body.getAngle();

    pushMatrix();
    translate(pos.x, pos.y);
    rotate(-a);   // Box2D rotates the other way: -1 * angle
    fill(175);
    stroke(0);
    rectMode(CENTER);
    rect(0, 0, w, h);
    popMatrix();
  }

  // Remove the body from the Box2D world
  void killBody() {
    box2d.destroyBody(body);
  }

  // Has the box fallen off the bottom of the window?
  // (Not in the book; it keeps the lists from growing forever.)
  boolean done() {
    Vec2 pos = box2d.getBodyPixelCoord(body);
    if (pos.y > height + w) {
      killBody();
      return true;
    }
    return false;
  }
}
