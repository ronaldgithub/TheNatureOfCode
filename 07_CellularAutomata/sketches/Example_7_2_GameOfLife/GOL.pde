class GOL {
  int w = 8;          // cell size in pixels
  int columns, rows;
  int[][] board;      // the current generation

  GOL() {
    columns = width/w;
    rows = height/w;
    board = new int[columns][rows];
    init();
  }

  // Every cell starts as 0 or 1 at random
  void init() {
    for (int i = 0; i < columns; i++) {
      for (int j = 0; j < rows; j++) {
        board[i][j] = int(random(2));
      }
    }
  }

  void generate() {
    // The next generation goes into a fresh array
    int[][] next = new int[columns][rows];

    // Loop over every cell, skipping the edges
    for (int x = 1; x < columns-1; x++) {
      for (int y = 1; y < rows-1; y++) {

        // Add up the states of the 3x3 block around the cell...
        int neighbors = 0;
        for (int i = -1; i <= 1; i++) {
          for (int j = -1; j <= 1; j++) {
            neighbors += board[x+i][y+j];
          }
        }
        // ...and take the cell itself back out
        neighbors -= board[x][y];

        // The rules of life
        if      ((board[x][y] == 1) && (neighbors <  2)) next[x][y] = 0;  // loneliness
        else if ((board[x][y] == 1) && (neighbors >  3)) next[x][y] = 0;  // overpopulation
        else if ((board[x][y] == 0) && (neighbors == 3)) next[x][y] = 1;  // birth
        else                                             next[x][y] = board[x][y];  // stasis
      }
    }

    // The next generation becomes the current one
    board = next;
  }

  // Black when state = 1, white when state = 0
  void display() {
    for (int i = 0; i < columns; i++) {
      for (int j = 0; j < rows; j++) {
        if (board[i][j] == 1) fill(0);
        else                  fill(255);
        stroke(0);
        rect(i*w, j*w, w, w);
      }
    }
  }
}
