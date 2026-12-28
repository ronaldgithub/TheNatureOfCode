class DNA {
  // The genetic sequence: one force vector per frame of the rocket's life
  PVector[] genes;
  // How strong can the thruster be?
  float maxforce = 0.1;

  // Random DNA
  DNA() {
    genes = new PVector[lifetime];
    for (int i = 0; i < genes.length; i++) {
      genes[i] = PVector.random2D();           // random direction, length 1
      genes[i].mult(random(0, maxforce));      // random strength
    }
  }

  // DNA made from given genes (used for children)
  DNA(PVector[] newgenes) {
    genes = newgenes;
  }

  // Crossover: random midpoint, the same as in the Shakespeare example
  DNA crossover(DNA partner) {
    PVector[] child = new PVector[genes.length];
    int midpoint = int(random(genes.length));
    for (int i = 0; i < genes.length; i++) {
      if (i > midpoint) child[i] = genes[i];
      else              child[i] = partner.genes[i];
    }
    return new DNA(child);
  }

  // Mutation: a gene becomes a new random force
  void mutate(float m) {
    for (int i = 0; i < genes.length; i++) {
      if (random(1) < m) {
        genes[i] = PVector.random2D();
        genes[i].mult(random(0, maxforce));
      }
    }
  }
}
