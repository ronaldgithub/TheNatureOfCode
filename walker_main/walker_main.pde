// A Walker object
 Walker walker;

void setup() {
  size(640, 240);
  walker = new Walker();
  background(255);
}

void draw() {
   walker.step();
  //walker.horizontal_step();
  walker.show();
}
