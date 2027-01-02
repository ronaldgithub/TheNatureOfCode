class Lollipop {

  Body body;
  float w, h;   // the stick
  float r;      // the circle

  Lollipop(float x, float y) {
    w = 8;
    h = 24;
    r = 8;

    // Making the body
    BodyDef bd = new BodyDef();
    bd.type = BodyType.DYNAMIC;
    bd.position.set(box2d.coordPixelsToWorld(x, y));
    body = box2d.createBody(bd);

    // Making shape 1 (the rectangle)
    PolygonShape ps = new PolygonShape();
    float box2dW = box2d.scalarPixelsToWorld(w/2);
    float box2dH = box2d.scalarPixelsToWorld(h/2);
    ps.setAsBox(box2dW, box2dH);

    // Making shape 2 (the circle)
    CircleShape cs = new CircleShape();
    cs.m_radius = box2d.scalarPixelsToWorld(r);
    // By default a shape sits at the body's center. Move the circle up
    // to the top of the stick: an offset of (0, -h/2) pixels.
    Vec2 offset = new Vec2(0, -h/2);
    offset = box2d.vectorPixelsToWorld(offset);
    cs.m_p.set(offset.x, offset.y);   // the shape's local position

    // Attach both shapes to the same body
    body.createFixture(ps, 1.0);
    body.createFixture(cs, 1.0);
  }

  void display() {
    Vec2 pos = box2d.getBodyPixelCoord(body);
    float a = body.getAngle();

    rectMode(CENTER);
    pushMatrix();
    translate(pos.x, pos.y);
    rotate(-a);
    fill(175);
    stroke(0);
    // First the rectangle at (0,0)
    rect(0, 0, w, h);
    // Then the ellipse offset at (0, -h/2): EXACTLY as in the Box2D shape!
    ellipse(0, -h/2, r*2, r*2);
    popMatrix();
  }

  void killBody() {
    box2d.destroyBody(body);
  }

  boolean done() {
    Vec2 pos = box2d.getBodyPixelCoord(body);
    if (pos.y > height + w*h) {
      killBody();
      return true;
    }
    return false;
  }
}
