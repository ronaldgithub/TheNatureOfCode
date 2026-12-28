class LSystem {
  String sentence;   // the current sentence
  Rule[] ruleset;    // the production rules
  int generation;    // how many times the rules were applied

  LSystem(String axiom, Rule[] r) {
    sentence = axiom;
    ruleset = r;
    generation = 0;
  }

  // Apply the rules once to make the next generation
  void generate() {
    // A StringBuffer for the next sentence (faster than += on a String)
    StringBuffer nextgen = new StringBuffer();
    for (int i = 0; i < sentence.length(); i++) {
      char curr = sentence.charAt(i);
      // By default the character stays the same...
      String replace = "" + curr;
      // ...unless a rule matches it
      for (int j = 0; j < ruleset.length; j++) {
        if (ruleset[j].getA() == curr) {
          replace = ruleset[j].getB();
          break;
        }
      }
      nextgen.append(replace);
    }
    sentence = nextgen.toString();
    generation++;
  }

  String getSentence() {
    return sentence;
  }

  int getGeneration() {
    return generation;
  }
}
