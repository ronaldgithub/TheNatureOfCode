class KochLine {
  // A line between two points: start and end
  PVector start;
  PVector end;

  KochLine(PVector a, PVector b) {
    start = a.copy();
    end = b.copy();
  }

  void display() {
    stroke(0);
    line(start.x, start.y, end.x, end.y);
  }

  // Point A: the start of the line
  PVector kochA() {
    return start.copy();
  }

  // Point B: one third of the way along
  PVector kochB() {
    PVector v = PVector.sub(end, start);  // from start to end
    v.div(3);                             // one third of the length
    v.add(start);                         // add it to the start
    return v;
  }

  // Point C: the tip of the bump
  PVector kochC() {
    PVector a = start.copy();             // start at the beginning
    PVector v = PVector.sub(end, start);
    v.div(3);
    a.add(v);                             // move 1/3 of the way (point B)
    v.rotate(-radians(60));               // rotate "above" the line by 60 degrees
    a.add(v);                             // move along that vector to C
    return a;
  }

  // Point D: two thirds of the way along
  PVector kochD() {
    PVector v = PVector.sub(end, start);
    v.mult(2/3.0);
    v.add(start);
    return v;
  }

  // Point E: the end of the line
  PVector kochE() {
    return end.copy();
  }
}
