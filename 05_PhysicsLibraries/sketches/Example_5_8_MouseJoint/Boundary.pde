// A fixed (STATIC) rectangle: Box2D never moves it
class Boundary {

  // A boundary is a simple rectangle with x, y, width and height (in pixels)
  float x, y;
  float w, h;
  Body b;

  Boundary(float x_, float y_, float w_, float h_) {
    x = x_;
    y = y_;
    w = w_;
    h = h_;

    // Build the Box2D body and shape
    BodyDef bd = new BodyDef();
    bd.position.set(box2d.coordPixelsToWorld(x, y));
    // Make it fixed by setting the type to STATIC!
    bd.type = BodyType.STATIC;
    b = box2d.createBody(bd);

    // Box2D wants HALF the width and height
    float box2dW = box2d.scalarPixelsToWorld(w/2);
    float box2dH = box2d.scalarPixelsToWorld(h/2);
    PolygonShape ps = new PolygonShape();
    ps.setAsBox(box2dW, box2dH);

    // The createFixture() shortcut: shape + density, default friction etc.
    b.createFixture(ps, 1);

    // Store a reference to this object in the body (used for collisions)
    b.setUserData(this);
  }

  // It can never move, so we draw it the old-fashioned way,
  // with our own variables. No need to ask Box2D.
  void display() {
    fill(0);
    stroke(0);
    rectMode(CENTER);
    rect(x, y, w, h);
  }
}
