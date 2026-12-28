class DNA {
  char[] genes;    // the genotype: one character per gene
  float fitness;

  // Create DNA randomly
  DNA() {
    genes = new char[target.length()];
    for (int i = 0; i < genes.length; i++) {
      // A random character with an ASCII value from 32 to 127
      genes[i] = (char) random(32, 128);
    }
  }

  // Fitness = the fraction of characters that are correct
  void fitness() {
    int score = 0;
    for (int i = 0; i < genes.length; i++) {
      if (genes[i] == target.charAt(i)) {
        score++;
      }
    }
    fitness = float(score)/target.length();
  }

  // Crossover: "random midpoint" method
  DNA crossover(DNA partner) {
    // The child starts with random genes, overwritten below
    DNA child = new DNA();
    int midpoint = int(random(genes.length));
    for (int i = 0; i < genes.length; i++) {
      // After the midpoint, genes from this parent; before it, from the partner
      if (i > midpoint) child.genes[i] = genes[i];
      else              child.genes[i] = partner.genes[i];
    }
    return child;
  }

  // Mutation: every gene has a small chance to become a new random character
  void mutate(float mutationRate) {
    for (int i = 0; i < genes.length; i++) {
      if (random(1) < mutationRate) {
        genes[i] = (char) random(32, 128);
      }
    }
  }

  // Convert to a String: the PHENOTYPE
  String getPhrase() {
    return new String(genes);
  }
}
