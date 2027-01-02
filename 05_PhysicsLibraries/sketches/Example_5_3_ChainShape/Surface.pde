class Surface {

  // Our own list of the points, in pixels, so we can draw them easily
  // (redundant: the ChainShape stores them too, in world coordinates)
  ArrayList<Vec2> surface;

  Surface() {
    surface = new ArrayList<Vec2>();
    // 3 vertices in pixel coordinates
    surface.add(new Vec2(0, height/2+50));
    surface.add(new Vec2(width/2, height/2+50));
    surface.add(new Vec2(width, height/2));

    ChainShape chain = new ChainShape();

    // Make an array of Vec2 for the ChainShape,
    // converting each vertex to Box2D world coordinates
    Vec2[] vertices = new Vec2[surface.size()];
    for (int i = 0; i < vertices.length; i++) {
      vertices[i] = box2d.coordPixelsToWorld(surface.get(i));
    }

    // Create the ChainShape with the array of Vec2
    chain.createChain(vertices, vertices.length);

    // Attach the shape to a body. The body needs no position (the vertices
    // say where it is) and no type (STATIC is the default).
    BodyDef bd = new BodyDef();
    Body body = box2d.world.createBody(bd);
    body.createFixture(chain, 1);
  }

  void display() {
    strokeWeight(1);
    stroke(0);
    noFill();
    // Draw the ChainShape as a series of vertices
    beginShape();
    for (Vec2 v : surface) {
      vertex(v.x, v.y);
    }
    endShape();
  }
}
