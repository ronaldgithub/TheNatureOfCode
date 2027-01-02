// A circle with a Box2D body
class Particle {

  Body body;
  float r;

  Particle(float x, float y, float r_) {
    r = r_;

    BodyDef bd = new BodyDef();
    bd.type = BodyType.DYNAMIC;
    bd.position = box2d.coordPixelsToWorld(x, y);
    body = box2d.createBody(bd);

    // A circle shape: the radius must be converted to world units too
    CircleShape cs = new CircleShape();
    cs.m_radius = box2d.scalarPixelsToWorld(r);

    FixtureDef fd = new FixtureDef();
    fd.shape = cs;
    fd.density = 1;
    fd.friction = 0.01;
    fd.restitution = 0.3;
    body.createFixture(fd);
  }

  void display() {
    Vec2 pos = box2d.getBodyPixelCoord(body);
    float a = body.getAngle();
    pushMatrix();
    translate(pos.x, pos.y);
    rotate(-a);
    fill(175);
    stroke(0);
    strokeWeight(1);
    ellipse(0, 0, r*2, r*2);
    // A line so you can see the circle rotate
    line(0, 0, r, 0);
    popMatrix();
  }

  void killBody() {
    box2d.destroyBody(body);
  }

  // Is it below the window? (Here we only ask; the Pair removes the bodies.)
  boolean done() {
    Vec2 pos = box2d.getBodyPixelCoord(body);
    return pos.y > height + r*2;
  }
}
