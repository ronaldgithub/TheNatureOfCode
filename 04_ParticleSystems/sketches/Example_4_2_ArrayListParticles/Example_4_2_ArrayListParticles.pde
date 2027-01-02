// Example 4.2: ArrayList of particles with Iterator
// The Nature of Code (1st edition), Chapter 4 Particle Systems, section 4.3
//
// Run (from the repo root):
//   Invoke-Sketch 04_ParticleSystems\sketches\Example_4_2_ArrayListParticles
//   & "C:\Program Files\Processing\Processing.exe" cli --sketch="04_ParticleSystems\sketches\Example_4_2_ArrayListParticles" --run
//   or press Ctrl+Shift+B in VS Code with this file open
//
// A fountain: every frame one new Particle is added to an ArrayList, and
// every dead Particle is removed from it. An Iterator walks through the list
// so removing while looping is safe. The Particle tab is the same as Example 4.1.

// Processing doesn't import Iterator by default (since Processing 2)
import java.util.Iterator;

ArrayList<Particle> particles;

void setup() {
  size(200, 200);
  particles = new ArrayList<Particle>();
}

void draw() {
  background(255);

  // A new Particle object is added to the ArrayList every cycle through draw()
  particles.add(new Particle(new PVector(width/2, 50)));

  // Using an Iterator object instead of counting with int i
  Iterator<Particle> it = particles.iterator();
  while (it.hasNext()) {
    Particle p = it.next();
    p.run();
    if (p.isDead()) {
      it.remove();   // the Iterator does the deleting for us
    }
  }
}
