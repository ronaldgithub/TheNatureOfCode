// Example 8.9: Simple L-system sentence generation
// The Nature of Code (1st edition), Chapter 8 Fractals, section 8.6
//
// Run (from the repo root):
//   Invoke-Sketch 08_Fractals\sketches\Example_8_9_SimpleLSystem
//   & "C:\Program Files\Processing\Processing.exe" cli --sketch="08_Fractals\sketches\Example_8_9_SimpleLSystem" --run
//   or press Ctrl+Shift+B in VS Code with this file open
//
// Lindenmayer's algae L-system. Axiom: A. Rules: A -> AB, B -> A.
// Click to apply the rules once more. Each generation is printed to the
// console, as in the book. The current sentence is also shown in the window
// (that part is added; the book only uses println()).

// Start with an axiom
String current = "A";
// Keep track of how many generations
int count = 0;

void setup() {
  size(640, 360);
  println("Generation " + count + ": " + current);
}

void draw() {
  background(255);
  fill(0);
  text("Generation " + count + " (" + current.length() + " characters). Click for the next one.", 10, 20);
  // Wrap the sentence inside a box below the title
  text(current, 10, 40, width-20, height-50);
}

void mousePressed() {
  String next = "";
  // Traverse the current String and make the new one
  for (int i = 0; i < current.length(); i++) {
    char c = current.charAt(i);
    if (c == 'A') {
      next += "AB";   // production rule A -> AB
    } else if (c == 'B') {
      next += "A";    // production rule B -> A
    }
  }
  current = next;
  count++;
  println("Generation " + count + ": " + current);
}
