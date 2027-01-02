class ParticleSystem {

  ArrayList<Particle> particles;
  // This ParticleSystem has an origin point where each Particle begins
  // (an "emitter")
  PVector origin;

  ParticleSystem(PVector location) {
    origin = location.get();
    particles = new ArrayList<Particle>();
  }

  void addParticle() {
    // The origin is passed to each Particle when it is added
    particles.add(new Particle(origin));
  }

  // The loop from Example 4.2, now inside the class
  void run() {
    Iterator<Particle> it = particles.iterator();
    while (it.hasNext()) {
      Particle p = it.next();
      p.run();
      if (p.isDead()) {
        it.remove();
      }
    }
  }
}
