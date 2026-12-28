class GOL {
  int w = 8;          // cell size in pixels
  int columns, rows;
  Cell[][] board;     // a grid of Cell objects instead of ints

  GOL() {
    columns = width/w;
    rows = height/w;
    board = new Cell[columns][rows];
    init();
  }

  // Make a fresh grid of cells; each Cell picks a random state
  void init() {
    for (int i = 0; i < columns; i++) {
      for (int j = 0; j < rows; j++) {
        board[i][j] = new Cell(i*w, j*w, w);
      }
    }
  }

  void generate() {
    // Step 1: every cell remembers its current state as "previous"
    for (int i = 0; i < columns; i++) {
      for (int j = 0; j < rows; j++) {
        board[i][j].savePrevious();
      }
    }

    // Step 2: compute the new states, counting neighbors with "previous"
    for (int x = 1; x < columns-1; x++) {
      for (int y = 1; y < rows-1; y++) {

        int neighbors = 0;
        for (int i = -1; i <= 1; i++) {
          for (int j = -1; j <= 1; j++) {
            neighbors += board[x+i][y+j].previous;
          }
        }
        neighbors -= board[x][y].previous;

        // The rules of life
        if      ((board[x][y].state == 1) && (neighbors <  2)) board[x][y].newState(0);
        else if ((board[x][y].state == 1) && (neighbors >  3)) board[x][y].newState(0);
        else if ((board[x][y].state == 0) && (neighbors == 3)) board[x][y].newState(1);
        // else do nothing: the state stays the same
      }
    }
  }

  void display() {
    for (int i = 0; i < columns; i++) {
      for (int j = 0; j < rows; j++) {
        board[i][j].display();
      }
    }
  }
}
