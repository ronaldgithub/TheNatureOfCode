class Walker {

  int x;
  int y;

  Walker() {
    this.x = width / 2;
    this.y = height / 2;
  }

  void show() {
    stroke(0);
    point(this.x, this.y);
  }

  void step() {
    // A random decimal number between 0.0 and 1.0 (1.0 itself never comes out)
    float r = random(1);

    // Split the range 0..1 into slices; the size of a slice is its probability.
    //   0.0 - 0.4  -> right  (40%)
    //   0.4 - 0.6  -> left   (20%)
    //   0.6 - 0.8  -> down   (20%)
    //   0.8 - 1.0  -> up     (20%)
    if (r < 0.4) {
      this.x++;          // a 40% chance of moving to the right!
    } else if (r < 0.6) {
      this.x--;
    } else if (r < 0.8) {
      this.y++;
    } else {
      this.y--;
    }
  }
}
