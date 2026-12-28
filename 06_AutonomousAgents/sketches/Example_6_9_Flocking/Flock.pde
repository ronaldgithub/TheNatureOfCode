// Almost the ParticleSystem from Chapter 4
class Flock {

  ArrayList<Boid> boids;

  Flock() {
    boids = new ArrayList<Boid>();
  }

  void run() {
    for (Boid b : boids) {
      // The one change: each Boid must know about all the other Boids
      b.run(boids);
    }
  }

  void addBoid(Boid b) {
    boids.add(b);
  }
}
