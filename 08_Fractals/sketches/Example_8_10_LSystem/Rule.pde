// A production rule: replace the character a (predecessor)
// with the string b (successor)
class Rule {
  char a;
  String b;

  Rule(char a_, String b_) {
    a = a_;
    b = b_;
  }

  char getA() {
    return a;
  }

  String getB() {
    return b;
  }
}
