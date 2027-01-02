class CA {
  int[] cells;    // the current generation
  int[] ruleset;  // what each neighborhood becomes
  int w = 10;     // cell size in pixels

  // The CA keeps track of how many generations have passed
  int generation = 0;

  CA() {
    cells = new int[width/w];
    // Rule 90 (stored with the bits in "reverse" order, see the notes)
    ruleset = new int[] {0, 1, 0, 1, 1, 0, 1, 0};
    // All cells start at 0, except the center cell
    cells[cells.length/2] = 1;
  }

  // Compute the next generation
  void generate() {
    int[] nextgen = new int[cells.length];
    // Skip the first and last cell: the edges stay 0
    for (int i = 1; i < cells.length-1; i++) {
      int left  = cells[i-1];
      int me    = cells[i];
      int right = cells[i+1];
      nextgen[i] = rules(left, me, right);
    }
    cells = nextgen;
    generation++;
  }

  // Look up the new state: "abc" read as a binary number is the index
  int rules(int a, int b, int c) {
    String s = "" + a + b + c;
    int index = Integer.parseInt(s, 2);
    return ruleset[index];
  }

  // Draw the current generation as one row of squares
  void display() {
    for (int i = 0; i < cells.length; i++) {
      if (cells[i] == 1) fill(0);
      else               fill(255);
      rect(i*w, generation*w, w, w);
    }
  }
}
