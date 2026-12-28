# Example 4.8: Image texture particle system

Book: *The Nature of Code* (1st ed.), Chapter 4 Particle Systems, 4.13 Image Textures and Additive Blending (ParticleSystems.pdf, pages 41-44).
Files: [Example_4_8_ImageTexture.pde](Example_4_8_ImageTexture.pde) (main), [ParticleSystem.pde](ParticleSystem.pde), [Particle.pde](Particle.pde), [data/texture.png](data/texture.png).

```powershell
Invoke-Sketch 04_ParticleSystems\sketches\Example_4_8_ImageTexture
```

## What it does

**Smoke** on a black background. Soft gray puffs rise from a point near the bottom and fade away. Move the mouse left or right: the wind follows it and the smoke bends that way.

(The book only shows pieces of this example. The Particle and ParticleSystem tabs follow the earlier examples. `texture.png` is a 32×32 white blob that fades to transparent at the edges; I generated it for this repo.)

## Same algorithm, different look

Drawing a white circle per particle looks like a pile of dots. Drawing a **fuzzy, semi-transparent image** per particle looks like smoke. The algorithm is identical; only `display()` changes. A lot of effect for very little code.

## The image

**1. Load it once**, in `setup()`:

```java
PImage img;
img = loadImage("texture.png");   // from the sketch's data/ folder
```

Use **PNG**: it keeps the alpha channel (transparency), which is what makes overlapping particles blend softly. Load it **once** and hand the same `PImage` to every particle. Loading it per particle would be terribly slow.

**2. Draw it** instead of an ellipse:

```java
void render() {
  imageMode(CENTER);       // (x, y) is the center of the image
  tint(255, lifespan);     // tint() is fill() for images
  image(img, location.x, location.y);
}
```

`lifespan` starts at 100 here (not 255), so even a new puff is quite transparent.

## Gaussian velocities

Back to the Introduction ([Example I.4](../../../00_Introduction/sketches/Example_I_4_Gaussian/NOTES.md)):

```java
float vx = (float) generator.nextGaussian()*0.3;
float vy = (float) generator.nextGaussian()*0.3 - 1.0;
```

Most particles go **roughly straight up** (vy around −1, vx around 0), and a few stray off. With `random()` every direction would be equally likely, and it would look like a fountain. With a Gaussian it looks like a column of smoke. (`randomGaussian()` would work too.)

## Wind from the mouse

```java
float dx = map(mouseX, 0, width, -0.2, 0.2);
ps.applyForce(new PVector(dx, 0));
```

Mouse on the left → wind to the left, in the middle → no wind.

## Imports

Since Processing 2, both `Iterator` and `Random` need an import:

```java
import java.util.Iterator;
import java.util.Random;
```

## Key idea

**The look of a particle system is mostly in how one particle is drawn.** A soft PNG with alpha plus `tint(255, lifespan)` turns dots into smoke.

## Things to try

- Replace `image(...)` with `ellipse(location.x, location.y, 32, 32)` (white fill, alpha `lifespan`). Compare.
- Use `tint(255, 100, 0, lifespan)` (orange). Fire?
- Change the 0.3 in the Gaussians into 1.0.

## Related exercises (do them yourself!)

- **Exercise 4.11:** make your own textures. Can you make it look like fire instead of smoke?
- **Exercise 4.12:** an array of images, each particle gets a different one. Load every image only once.
