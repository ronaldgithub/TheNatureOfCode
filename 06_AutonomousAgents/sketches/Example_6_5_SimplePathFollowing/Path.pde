class Path {

  // A Path is only two points, start and end
  PVector start;
  PVector end;
  // A path has a radius, i.e. how wide it is
  float radius;

  Path(PVector s, PVector e) {
    radius = 20;
    start = s;
    end = e;
  }

  PVector getStart() {
    return start;
  }

  PVector getEnd() {
    return end;
  }

  void display() {
    // The road: a thick, see-through line, radius*2 wide
    strokeWeight(radius*2);
    stroke(0, 100);
    line(start.x, start.y, end.x, end.y);
    // The center line
    strokeWeight(1);
    stroke(0);
    line(start.x, start.y, end.x, end.y);
  }
}
