// A simple clickable button
class Button {
  float x, y, w, h;
  String txt;
  boolean clickedOn;
  boolean rolloverOn;

  Button(float x_, float y_, float w_, float h_, String s) {
    x = x_;
    y = y_;
    w = w_;
    h = h_;
    txt = s;
  }

  void display() {
    rectMode(CORNER);
    stroke(0);
    noFill();
    if (rolloverOn) fill(0.5);
    if (clickedOn)  fill(0);
    rect(x, y, w, h);

    float b = 0.0;
    if (clickedOn)       b = 1;
    else if (rolloverOn) b = 0.2;
    else                 b = 0;
    fill(b);
    textAlign(LEFT);
    text(txt, x+10, y+14);
  }

  boolean inside(int mx, int my) {
    return mx > x && mx < x + w && my > y && my < y + h;
  }

  // Is the mouse on the button when it's clicked?
  boolean clicked(int mx, int my) {
    clickedOn = inside(mx, my);
    return clickedOn;
  }

  // Called every frame: highlight the button when the mouse is over it
  boolean rollover(int mx, int my) {
    rolloverOn = inside(mx, my);
    return rolloverOn;
  }

  // Un-highlight after the mouse is released
  void released() {
    clickedOn = false;
  }
}
