// The Bob is a Mover with damping and mouse dragging
// (not printed in the book; follows the book's web version)
class Bob {

  PVector location;
  PVector velocity;
  PVector acceleration;
  float mass = 24;

  // Arbitrary damping to simulate friction / drag
  float damping = 0.98;

  // For mouse interaction
  PVector dragOffset;
  boolean dragging = false;

  Bob(float x, float y) {
    location = new PVector(x, y);
    velocity = new PVector();
    acceleration = new PVector();
    dragOffset = new PVector();
  }

  // Standard Euler integration (same as the Mover)
  void update() {
    velocity.add(acceleration);
    velocity.mult(damping);
    location.add(velocity);
    acceleration.mult(0);
  }

  // Newton's law: F = M * A
  void applyForce(PVector force) {
    PVector f = PVector.div(force, mass);
    acceleration.add(f);
  }

  void display() {
    stroke(0);
    strokeWeight(2);
    fill(175);
    if (dragging) {
      fill(50);
    }
    ellipse(location.x, location.y, mass*2, mass*2);
    strokeWeight(1);
  }

  // Was the mouse pressed on the bob?
  void clicked(int mx, int my) {
    float d = dist(mx, my, location.x, location.y);
    if (d < mass) {
      dragging = true;
      // Remember where on the bob we grabbed it
      dragOffset.x = location.x - mx;
      dragOffset.y = location.y - my;
    }
  }

  void stopDragging() {
    dragging = false;
  }

  // While dragging, the bob simply follows the mouse
  void drag(int mx, int my) {
    if (dragging) {
      location.x = mx + dragOffset.x;
      location.y = my + dragOffset.y;
    }
  }
}
