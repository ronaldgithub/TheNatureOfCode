# Example 4.5: Particle system inheritance and polymorphism

Book: *The Nature of Code* (1st ed.), Chapter 4 Particle Systems, 4.6 to 4.10 (ParticleSystems.pdf, pages 18-30).
Files: [Example_4_5_ParticleSystemPolymorphism.pde](Example_4_5_ParticleSystemPolymorphism.pde) (main), [ParticleSystem.pde](ParticleSystem.pde), [Particle.pde](Particle.pde) (same as Example 4.1), [Confetti.pde](Confetti.pde).

```powershell
Invoke-Sketch 04_ParticleSystems\sketches\Example_4_5_ParticleSystemPolymorphism
```

## What it does

A fountain with two kinds of particles mixed: **round dots** and **little squares** that spin as they move sideways. About half of each.

(The book doesn't print the main tab; it's the one from Example 4.3, with a bigger window.)

## The problem

Say we want different confetti: HappyConfetti, FunConfetti, WackyConfetti. Separate classes, but:

1. **Lots of copy/paste**: they all need location, velocity, `update()`, ...
2. **Which list?** `ArrayList<HappyConfetti>`, `ArrayList<FunConfetti>`, ... three lists and three loops for everything.

**Inheritance** solves 1, **polymorphism** solves 2.

## Inheritance: "a Dog is an Animal"

```java
class Animal {             // parent (superclass)
  int age;
  void eat()   { println("Yum!"); }
  void sleep() { println("Zzzzzz"); }
}

class Dog extends Animal { // child (subclass)
  Dog() { super(); }       // run the parent's constructor
  void bark() { println("WOOF!"); }
}
```

- **`extends`**: Dog gets all of Animal's variables and functions for free. A class can extend only one class (but chains are fine: Terrier extends Dog extends Animal).
- **`super()`**: calls the parent's constructor. `super(l)` passes arguments along.
- A child can **add** things (`bark()`, a `haircolor` variable).
- A child can **override** a function: write `eat()` again in Dog, and Dogs eat that way.
- **`super.eat()`** inside the override: do the parent's version *and* something extra.

In this sketch:

```java
class Confetti extends Particle {
  Confetti(PVector l) {
    super(l);
  }
  void display() { ... a spinning square ... }   // override
}
```

Confetti has *no* `update()`, `run()` or `isDead()`: it inherits them. It only overrides how it looks.

The spin is a quick trick: `theta = map(location.x, 0, width, 0, TWO_PI*2)`. On the left edge it's not rotated, on the right edge it has turned twice. No angular velocity needed.

## Polymorphism: "many forms"

A Dog is a Dog, but also an Animal. So this is legal:

```java
Animal spot = new Dog();
```

And if Dog overrides `eat()`, `spot.eat()` still runs **Dog's** version: Java looks at what the object *really* is.

So one list does it all:

```java
ArrayList<Particle> particles;           // Particles AND Confetti
...
if (r < 0.5) particles.add(new Particle(origin));
else         particles.add(new Confetti(origin));
...
Particle p = it.next();
p.run();     // a Confetti draws a square, a Particle draws a circle
```

The ParticleSystem never needs to know which is which.

## Key idea

**Inheritance: a child class reuses the parent's code and only overrides what's different. Polymorphism: store children in a list of the parent type; each one still behaves like itself.**

## Things to try

- Change the 50% to 90% Confetti.
- Make Confetti fall slower: override `update()` and call `super.update()` in it, plus something extra.
- Add a third kind: `class Spark extends Particle`, drawn as a short line.

## Related exercises (do them yourself!)

- **Exercise 4.7:** instead of `map()` for the Confetti's angle, use angular velocity and acceleration (Chapter 3).
- **Exercise 4.8:** different kinds of particles that differ in **behavior**, not only in looks.
