// Example 8.10: LSystem
// The Nature of Code (1st edition), Chapter 8 Fractals, section 8.6
//
// Run (from the repo root):
//   Invoke-Sketch 08_Fractals\sketches\Example_8_10_LSystem
//   & "C:\Program Files\Processing\Processing.exe" cli --sketch="08_Fractals\sketches\Example_8_10_LSystem" --run
//   or press Ctrl+Shift+B in VS Code with this file open
//
// An L-system drawn with turtle graphics. Axiom: F.
// Rule: F -> FF+[+F-F-F]-[-F+F+F]. Every click applies the rule once more
// (up to 5 times) and halves the line length, so a plant grows.
// (The book shows only this main tab; the Rule, LSystem and Turtle classes
// are from the web version. Added: rotate(-PI/2) so the turtle draws
// upward, and a limit of 5 generations.)

LSystem lsys;
Turtle turtle;

void setup() {
  size(600, 600);
  // A ruleset is an array of Rule objects
  Rule[] ruleset = new Rule[1];
  ruleset[0] = new Rule('F', "FF+[+F-F-F]-[-F+F+F]");
  // The L-system is created with an axiom and a ruleset
  lsys = new LSystem("F", ruleset);
  // The turtle gets a sentence, a starting length and an angle
  turtle = new Turtle(lsys.getSentence(), width/4, radians(25));
}

void draw() {
  background(255);
  fill(0);
  text("Generation " + lsys.getGeneration() + ". Click for the next one (up to 5).", 10, 20);
  // Start at the bottom of the window and draw upward
  translate(width/2, height);
  rotate(-PI/2);
  turtle.render();
}

void mousePressed() {
  // The sentence grows 8 times per generation, so stop at 5
  if (lsys.getGeneration() < 5) {
    // Generate a new sentence
    lsys.generate();
    turtle.setToDo(lsys.getSentence());
    // The length shrinks each generation
    turtle.changeLen(0.5);
  }
}
