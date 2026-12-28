class Oscillator {

  // Using a PVector to track two angles (one for x, one for y)!
  PVector angle;
  PVector velocity;
  PVector amplitude;

  Oscillator() {
    angle = new PVector();
    // Random velocities and amplitudes
    velocity = new PVector(random(-0.05, 0.05), random(-0.05, 0.05));
    amplitude = new PVector(random(width/2), random(height/2));
  }

  void oscillate() {
    angle.add(velocity);
  }

  void display() {
    float x = sin(angle.x)*amplitude.x;   // oscillating on the x-axis
    float y = sin(angle.y)*amplitude.y;   // oscillating on the y-axis

    pushMatrix();
    translate(width/2, height/2);
    stroke(0);
    fill(175);
    // Drawing the Oscillator as a line connecting a circle
    line(0, 0, x, y);
    ellipse(x, y, 16, 16);
    popMatrix();
  }
}
