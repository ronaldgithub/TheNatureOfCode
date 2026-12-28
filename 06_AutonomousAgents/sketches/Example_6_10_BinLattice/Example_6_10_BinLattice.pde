// Example 6.10: Bin-lattice spatial subdivision
// The Nature of Code (1st edition), Chapter 6 Autonomous Agents, section 6.14
//
// Run (from the repo root):
//   Invoke-Sketch 06_AutonomousAgents\sketches\Example_6_10_BinLattice
//   & "C:\Program Files\Processing\Processing.exe" cli --sketch="06_AutonomousAgents\sketches\Example_6_10_BinLattice" --run
//   or press Ctrl+Shift+B in VS Code with this file open
//
// 1000 boids flocking. The window is divided into a grid of cells, and each
// boid only compares itself with the boids in its own cell and the 8 cells
// around it, instead of with all 1000. The frame rate is shown at the top
// left. Press SPACE to switch between the grid and checking everyone, and
// compare the frame rates. Press G to show the grid.
// (The book only shows the idea and says the full code is on the website.
// This version is my own: the Boid tab is Example 6.9's, and the main tab
// builds the grid. Unlike the book's snippet, it also checks the
// neighboring cells, so boids near a cell border still see each other.)

ArrayList<Boid> boids;

// The grid: for every cell an ArrayList of the boids in it
ArrayList<Boid>[][] grid;
int resolution = 50;   // cell size in pixels (= the neighbor distance)
int cols, rows;

boolean useGrid = true;
boolean showGrid = false;

void setup() {
  size(640, 360);
  cols = width/resolution + 1;
  rows = height/resolution + 1;
  // Java can't make an array of generic ArrayLists directly,
  // so we make a plain one and fill it with ArrayList<Boid>s
  grid = new ArrayList[cols][rows];
  for (int i = 0; i < cols; i++) {
    for (int j = 0; j < rows; j++) {
      grid[i][j] = new ArrayList<Boid>();
    }
  }

  boids = new ArrayList<Boid>();
  for (int i = 0; i < 1000; i++) {
    boids.add(new Boid(random(width), random(height)));
  }
}

void draw() {
  background(255);

  // 1. Empty all the cells...
  for (int i = 0; i < cols; i++) {
    for (int j = 0; j < rows; j++) {
      grid[i][j].clear();
    }
  }
  // ...and register every boid in the cell for its location
  for (Boid b : boids) {
    int column = cellX(b.location.x);
    int row = cellY(b.location.y);
    grid[column][row].add(b);
  }

  // 2. Each boid flocks with its neighbors only
  for (Boid b : boids) {
    if (useGrid) {
      b.flock(neighbors(b));
    } else {
      b.flock(boids);        // the slow way: everyone
    }
    b.update();
    b.borders();
    b.render();
  }

  if (showGrid) {
    stroke(0, 40);
    for (int i = 0; i < cols; i++) line(i*resolution, 0, i*resolution, height);
    for (int j = 0; j < rows; j++) line(0, j*resolution, width, j*resolution);
  }

  // The frame rate, to compare the two methods
  fill(255, 200);
  noStroke();
  rect(0, 0, 230, 24);
  fill(0);
  text((useGrid ? "grid" : "everyone") + "   " + boids.size() + " boids   "
       + nf(frameRate, 0, 1) + " fps", 8, 16);
}

// Which column / row is this x / y in? (constrain: boids can be
// slightly outside the window before they wrap around)
int cellX(float x) {
  return constrain(int(x) / resolution, 0, cols-1);
}

int cellY(float y) {
  return constrain(int(y) / resolution, 0, rows-1);
}

// All boids in this boid's cell and the 8 cells around it
ArrayList<Boid> neighbors(Boid b) {
  ArrayList<Boid> result = new ArrayList<Boid>();
  int column = cellX(b.location.x);
  int row = cellY(b.location.y);
  for (int i = column-1; i <= column+1; i++) {
    for (int j = row-1; j <= row+1; j++) {
      if (i >= 0 && i < cols && j >= 0 && j < rows) {
        result.addAll(grid[i][j]);
      }
    }
  }
  return result;
}

void keyPressed() {
  if (key == ' ') useGrid = !useGrid;
  if (key == 'g' || key == 'G') showGrid = !showGrid;
}
