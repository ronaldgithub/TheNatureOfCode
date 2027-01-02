// A rectangle: its location is the top-left corner
class Obstacle {
  PVector location;
  float w, h;

  Obstacle(float x, float y, float w_, float h_) {
    location = new PVector(x, y);
    w = w_;
    h = h_;
  }

  void display() {
    stroke(0);
    fill(175);
    rect(location.x, location.y, w, h);
  }

  // Is the point v inside the rectangle?
  boolean contains(PVector v) {
    if (v.x > location.x && v.x < location.x + w && v.y > location.y && v.y < location.y + h) {
      return true;
    } else {
      return false;
    }
  }
}
