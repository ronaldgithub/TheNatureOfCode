class ParticleSystem {

  ArrayList<Particle> particles;
  PVector origin;
  PImage img;   // the texture, handed to every new Particle

  ParticleSystem(PVector location, PImage img_) {
    origin = location.get();
    img = img_;
    particles = new ArrayList<Particle>();
  }

  void addParticle() {
    particles.add(new Particle(origin, img));
  }

  void applyForce(PVector f) {
    for (Particle p : particles) {
      p.applyForce(f);
    }
  }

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
