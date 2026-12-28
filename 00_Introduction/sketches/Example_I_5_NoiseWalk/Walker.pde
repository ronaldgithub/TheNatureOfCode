class Walker {

  float x, y;     // location (float now: noise gives decimal values)
  float tx, ty;   // "time" (offset) in the noise space, one for x, one for y

  Walker() {
    // Two different starting points in the noise space, so that x and y
    // don't get the same values (otherwise it would only move diagonally)
    tx = 0;
    ty = 10000;
  }

  void show() {
    stroke(0);
    strokeWeight(2);
    fill(127);
    ellipse(x, y, 48, 48);
  }

  void step() {
    // noise() always returns 0..1; map() turns that into 0..width / 0..height
    x = map(noise(tx), 0, 1, 0, width);
    y = map(noise(ty), 0, 1, 0, height);

    // Move forward through "time": small steps = smooth movement
    tx += 0.01;
    ty += 0.01;
  }
}
