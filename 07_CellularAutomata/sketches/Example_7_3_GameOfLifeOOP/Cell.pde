class Cell {
  // Location and size
  float x, y;
  float w;

  int state;     // what is the cell's state now?
  int previous;  // what was its state in the last generation?

  Cell(float x_, float y_, float w_) {
    x = x_;
    y = y_;
    w = w_;
    state = int(random(2));
    previous = state;
  }

  // Remember the current state before a new one is computed
  void savePrevious() {
    previous = state;
  }

  void newState(int s) {
    state = s;
  }

  void display() {
    if      (previous == 0 && state == 1) fill(0, 0, 255);  // born: blue
    else if (state == 1)                  fill(0);          // alive: black
    else if (previous == 1 && state == 0) fill(255, 0, 0);  // died: red
    else                                  fill(255);        // dead: white
    stroke(0);
    rect(x, y, w, w);
  }
}
