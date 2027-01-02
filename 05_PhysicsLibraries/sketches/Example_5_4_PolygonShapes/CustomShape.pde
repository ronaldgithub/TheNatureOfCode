class CustomShape {

  Body body;

  CustomShape(float x, float y) {
    // An array of 4 vertices, in pixels, RELATIVE to the body's center.
    // Rules: counterclockwise order (in pixel terms) and convex only!
    Vec2[] vertices = new Vec2[4];
    // vectorPixelsToWorld: converts a vector (no offset, flips y), not a location
    vertices[0] = box2d.vectorPixelsToWorld(new Vec2(-15, 25));
    vertices[1] = box2d.vectorPixelsToWorld(new Vec2(15, 0));
    vertices[2] = box2d.vectorPixelsToWorld(new Vec2(20, -15));
    vertices[3] = box2d.vectorPixelsToWorld(new Vec2(-10, -10));

    // Making a polygon from that array
    PolygonShape ps = new PolygonShape();
    ps.set(vertices, vertices.length);

    BodyDef bd = new BodyDef();
    bd.type = BodyType.DYNAMIC;
    bd.position.set(box2d.coordPixelsToWorld(x, y));
    body = box2d.createBody(bd);

    body.createFixture(ps, 1.0);
  }

  void display() {
    Vec2 pos = box2d.getBodyPixelCoord(body);
    float a = body.getAngle();

    // Ask Box2D for the vertices: first the Fixture attached to the body...
    Fixture f = body.getFixtureList();
    // ...then the Shape attached to the Fixture
    PolygonShape ps = (PolygonShape) f.getShape();

    pushMatrix();
    translate(pos.x, pos.y);
    rotate(-a);
    fill(175);
    stroke(0);
    beginShape();
    // Loop through the vertices and convert each from Box2D space to pixels
    for (int i = 0; i < ps.getVertexCount(); i++) {
      Vec2 v = box2d.vectorWorldToPixels(ps.getVertex(i));
      vertex(v.x, v.y);
    }
    endShape(CLOSE);
    popMatrix();
  }

  void killBody() {
    box2d.destroyBody(body);
  }

  boolean done() {
    Vec2 pos = box2d.getBodyPixelCoord(body);
    if (pos.y > height + 50) {
      killBody();
      return true;
    }
    return false;
  }
}
