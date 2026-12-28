// Example 2.5: Fluid Resistance
// The Nature of Code (1st edition), Chapter 2 Forces, section 2.8
//
// Run (from the repo root):
//   Invoke-Sketch 02_Forces\sketches\Example_2_5_FluidResistance
//   & "C:\Program Files\Processing\Processing.exe" cli --sketch="02_Forces\sketches\Example_2_5_FluidResistance" --run
//   or press Ctrl+Shift+B in VS Code with this file open
//
// Balls fall from the top into a "liquid" (the gray bottom half). Inside the
// liquid they feel a drag force that slows them down; small balls slow down
// much more than big ones. See drag() in the Mover tab, and the Liquid tab.

Mover[] movers = new Mover[100];
Liquid liquid;

void setup() {
  size(360, 640);
  smooth();
  for (int i = 0; i < movers.length; i++) {
    // The book uses x = 0 for every mover, which puts them all on the left
    // edge (half outside the window). A random x spreads them out so you can
    // see each one fall. Change it back to 0 to see the book's version.
    movers[i] = new Mover(random(0.1, 5), random(width), 0);
  }
  // Low coefficient (0.1), otherwise the objects would stop very quickly
  liquid = new Liquid(0, height/2, width, height/2, 0.1);
}

void draw() {
  background(255);

  liquid.display();

  for (int i = 0; i < movers.length; i++) {

    // If a Mover is inside the Liquid, apply the drag force
    if (movers[i].isInside(liquid)) {
      movers[i].drag(liquid);
    }

    // Gravity scaled by mass (see Example 2.3)
    float m = 0.1 * movers[i].mass;
    PVector gravity = new PVector(0, m);
    movers[i].applyForce(gravity);

    movers[i].update();
    movers[i].display();
    movers[i].checkEdges();
  }
}
