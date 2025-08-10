
// A Walker object
 Walker walker;

//{!1} Remember how p5.js works? setup() is executed once when the sketch starts.
void setup() {
  size(640, 240);
  // Create the walker.
  walker = new Walker();
  background(255);
}
//{!1} Then draw() loops forever and ever (until you quit).
void draw() {
  // Call functions on the walker.
  walker.step();
  walker.show();
}//{!1} Then draw() loops forever and ever (until you quit).
