// Example 8.5: Koch curve
// The Nature of Code (1st edition), Chapter 8 Fractals, section 8.4
//
// Run (from the repo root):
//   Invoke-Sketch 08_Fractals\sketches\Example_8_5_KochCurve
//   & "C:\Program Files\Processing\Processing.exe" cli --sketch="08_Fractals\sketches\Example_8_5_KochCurve" --run
//   or press Ctrl+Shift+B in VS Code with this file open
//
// The Koch curve, built with objects: every segment is a KochLine in an
// ArrayList. generate() replaces each line with four new ones (with a
// bump in the middle). Applied five times, that gives 4^5 = 1024 lines.
// (PVector.get() from the book is copy() in current Processing.)

ArrayList<KochLine> lines;

void setup() {
  size(600, 300);
  background(255);
  lines = new ArrayList<KochLine>();
  PVector start = new PVector(0, 200);
  PVector end   = new PVector(width, 200);
  // The first KochLine: across the whole window
  lines.add(new KochLine(start, end));

  // Arbitrarily apply the Koch rules five times
  for (int i = 0; i < 5; i++) {
    generate();
  }
}

void draw() {
  background(255);
  for (KochLine l : lines) {
    l.display();
  }
}

void generate() {
  // The next generation goes into a new list (like the Game of Life)
  ArrayList<KochLine> next = new ArrayList<KochLine>();
  for (KochLine l : lines) {
    // Each line computes the five points of its replacement
    PVector a = l.kochA();
    PVector b = l.kochB();
    PVector c = l.kochC();
    PVector d = l.kochD();
    PVector e = l.kochE();
    // One line becomes four
    next.add(new KochLine(a, b));
    next.add(new KochLine(b, c));
    next.add(new KochLine(c, d));
    next.add(new KochLine(d, e));
  }
  // The new list is now the one we care about
  lines = next;
}
