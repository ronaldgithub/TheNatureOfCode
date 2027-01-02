# Example 4.2: ArrayList of particles with Iterator

Book: *The Nature of Code* (1st ed.), Chapter 4 Particle Systems, 4.3 The ArrayList (ParticleSystems.pdf, pages 7-12).
Files: [Example_4_2_ArrayListParticles.pde](Example_4_2_ArrayListParticles.pde) (main), [Particle.pde](Particle.pde) (class, same as Example 4.1).

```powershell
Invoke-Sketch 04_ParticleSystems\sketches\Example_4_2_ArrayListParticles
```

## What it does

A small **fountain**: from a point near the top, a stream of dots sprays out, falls and fades. Every frame one particle is born and the dead ones disappear, so the number of particles stays about the same (≈ 128) and the sketch never slows down.

## Why an ArrayList instead of an array?

An array has a **fixed size**. A particle system needs a list that **grows and shrinks**: sometimes 0 things, sometimes 10,000. Java's `ArrayList` does that.

| | array | ArrayList |
|---|---|---|
| make | `new Particle[10]` | `new ArrayList<Particle>()` |
| add | `parray[i] = ...` | `plist.add(...)` |
| get | `parray[i]` | `plist.get(i)` |
| length | `parray.length` | `plist.size()` |
| remove | (not possible) | `plist.remove(i)` |

`<Particle>` is **generics**: you tell the list what type it holds, so `get()` returns a Particle without a cast.

There's also the **enhanced for loop**, "for each Particle p in particles":

```java
for (Particle p : particles) {
  p.run();
}
```

Lovely, but you **can't remove** elements while looping with it. And we need to remove dead particles.

## The trap: removing while counting forward

When you `remove(i)`, everything after it **shifts one place left**. Counting forward:

- i = 2 → particle C → delete! D and E slide from slots 3, 4 to 2, 3.
- i = 3 → particle **E**. D (now in slot 2) is **skipped**.

No crash, no error, just a silent bug. Two fixes:

1. **Loop backwards:** `for (int i = particles.size()-1; i >= 0; i--)`. Shifting only affects elements you've already seen.
2. **An Iterator** (used in this example):

```java
Iterator<Particle> it = particles.iterator();
while (it.hasNext()) {         // is there a next one?
  Particle p = it.next();      // give it to me
  p.run();
  if (p.isDead()) {
    it.remove();               // remove THAT one, safely
  }
}
```

The Iterator keeps track of where it is, so removing never skips anything.

## Processing detail: the import

The book's code doesn't import anything, but since Processing 2 you need:

```java
import java.util.Iterator;
```

(`ArrayList` is still imported automatically, `Iterator` isn't.)

## Key idea

**ArrayList for a list that grows and shrinks. To remove while looping, use an Iterator (or loop backwards).**

## Things to try

- Comment out the `it.remove()` and print `particles.size()` every frame. What happens to the number (and after a while the frame rate)?
- Add 5 particles per frame instead of 1.
- Rewrite the loop backwards with `int i` instead of the Iterator.
