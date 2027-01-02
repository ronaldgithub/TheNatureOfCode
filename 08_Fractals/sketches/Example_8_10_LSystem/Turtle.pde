// Reads a sentence and follows its instructions to draw
class Turtle {
  String todo;   // the sentence to draw
  float len;     // length of one step
  float theta;   // angle of one turn

  Turtle(String s, float l, float t) {
    todo = s;
    len = l;
    theta = t;
  }

  void render() {
    stroke(0, 175);
    for (int i = 0; i < todo.length(); i++) {
      // Look at each character one at a time
      char c = todo.charAt(i);
      if (c == 'F') {          // F: draw a line and move forward
        line(0, 0, len, 0);
        translate(len, 0);
      } else if (c == 'G') {   // G: move forward without drawing
        translate(len, 0);
      } else if (c == '+') {   // +: turn right
        rotate(theta);
      } else if (c == '-') {   // -: turn left
        rotate(-theta);
      } else if (c == '[') {   // [: save the current location
        pushMatrix();
      } else if (c == ']') {   // ]: go back to the saved location
        popMatrix();
      }
    }
  }

  void setToDo(String s) {
    todo = s;
  }

  void changeLen(float percent) {
    len *= percent;
  }
}
