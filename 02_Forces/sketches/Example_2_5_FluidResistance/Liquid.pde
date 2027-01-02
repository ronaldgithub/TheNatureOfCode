class Liquid {

  // A rectangle (x, y, w, h)...
  float x, y, w, h;
  // ...with a coefficient of drag: low = like air, high = like molasses
  float c;

  Liquid(float x_, float y_, float w_, float h_, float c_) {
    x = x_;
    y = y_;
    w = w_;
    h = h_;
    c = c_;
  }

  void display() {
    noStroke();
    fill(175);
    rect(x, y, w, h);
  }
}
