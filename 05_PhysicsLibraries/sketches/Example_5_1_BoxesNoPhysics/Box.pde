class Box {

  // Our Box object has an x,y location and a width and a height
  float x, y;
  float w, h;

  Box(float x_, float y_) {
    // The location is initialized in the constructor via arguments
    x = x_;
    y = y_;
    w = 16;
    h = 16;
  }

  // We draw the Box object using Processing's rect() function
  void display() {
    fill(175);
    stroke(0);
    rectMode(CENTER);
    rect(x, y, w, h);
  }
}
