class FlowField {

  // A flow field is a two-dimensional array of PVectors
  PVector[][] field;
  int cols, rows;     // columns and rows
  int resolution;     // how big is each cell, in pixels?

  FlowField(int r) {
    resolution = r;
    // Determine the number of columns and rows
    cols = width/resolution;
    rows = height/resolution;
    field = new PVector[cols][rows];
    init();
  }

  void init() {
    // In this example, we use Perlin noise to seed the vectors
    float xoff = 0;
    for (int i = 0; i < cols; i++) {
      float yoff = 0;
      for (int j = 0; j < rows; j++) {
        // Noise (0..1) mapped to an angle (0..TWO_PI)...
        float theta = map(noise(xoff, yoff), 0, 1, 0, TWO_PI);
        // ...and polar to Cartesian to get x and y of the vector (length 1)
        field[i][j] = new PVector(cos(theta), sin(theta));
        yoff += 0.1;
      }
      xoff += 0.1;
    }
  }

  // A function to return a PVector based on a location
  PVector lookup(PVector lookup) {
    // Which cell? constrain() keeps us inside the array
    int column = int(constrain(lookup.x/resolution, 0, cols-1));
    int row = int(constrain(lookup.y/resolution, 0, rows-1));
    // get() returns a COPY, so the vehicle can't change the field
    return field[column][row].get();
  }

  // Draw every vector as a little line with a dot at its head
  // (not in the book; it helps to see the field)
  void display() {
    for (int i = 0; i < cols; i++) {
      for (int j = 0; j < rows; j++) {
        float x = i*resolution + resolution/2;
        float y = j*resolution + resolution/2;
        PVector v = field[i][j];
        float len = resolution*0.4;
        stroke(0, 80);
        line(x - v.x*len, y - v.y*len, x + v.x*len, y + v.y*len);
        noStroke();
        fill(0, 80);
        ellipse(x + v.x*len, y + v.y*len, 3, 3);
      }
    }
  }
}
