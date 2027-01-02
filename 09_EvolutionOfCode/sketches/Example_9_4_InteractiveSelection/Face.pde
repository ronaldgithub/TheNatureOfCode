class Face {
  DNA dna;          // genotype
  float fitness;    // how much the user liked it
  float x, y;       // where it is drawn
  int wh = 70;      // size of the square around the face
  boolean rolloverOn;

  Face(DNA dna_, float x_, float y_) {
    dna = dna_;
    x = x_;
    y = y_;
    fitness = 1;
  }

  // The phenotype: map() turns each gene (0 to 1) into a size or position.
  // Colors use the genes directly, because colorMode(RGB, 1.0) is on.
  void display() {
    float[] g = dna.genes;
    float r         = map(g[0], 0, 1, 0, 70);
    color c         = color(g[1], g[2], g[3]);
    float eye_y     = map(g[4], 0, 1, 0, 5);
    float eye_x     = map(g[5], 0, 1, 0, 10);
    float eye_size  = map(g[6], 0, 1, 0, 10);
    color eyecolor  = color(g[7], g[8], g[9]);
    color mouthColor = color(g[10], g[11], g[12]);
    float mouth_y   = map(g[13], 0, 1, 0, 25);
    float mouth_x   = map(g[14], 0, 1, -25, 25);
    float mouthw    = map(g[15], 0, 1, 0, 50);
    float mouthh    = map(g[16], 0, 1, 0, 10);

    pushMatrix();
    translate(x, y);
    noStroke();

    // Head
    fill(c);
    ellipseMode(CENTER);
    ellipse(0, 0, r, r);

    // Eyes
    fill(eyecolor);
    rectMode(CENTER);
    rect(-eye_x, -eye_y, eye_size, eye_size);
    rect( eye_x, -eye_y, eye_size, eye_size);

    // Mouth
    fill(mouthColor);
    rect(mouth_x, mouth_y, mouthw, mouthh);

    // A box around the face, shaded when the mouse is over it
    stroke(0.25);
    if (rolloverOn) fill(0, 0.25);
    else            noFill();
    rectMode(CORNER);
    rect(-wh/2, -wh/2, wh, wh);
    popMatrix();

    // Show the fitness below the face
    textAlign(CENTER);
    if (rolloverOn) fill(0);
    else            fill(0.25);
    text(int(fitness), x, y+55);
  }

  float getFitness() {
    return fitness;
  }

  DNA getDNA() {
    return dna;
  }

  // Fitness goes up while the mouse is over the face
  void rollover(int mx, int my) {
    if (mx > x - wh/2 && mx < x + wh/2 && my > y - wh/2 && my < y + wh/2) {
      rolloverOn = true;
      fitness += 0.25;
    } else {
      rolloverOn = false;
    }
  }
}
