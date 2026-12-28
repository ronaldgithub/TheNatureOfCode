# Example 4.9: Additive blending

Book: *The Nature of Code* (1st ed.), Chapter 4 Particle Systems, 4.13 Image Textures and Additive Blending (ParticleSystems.pdf, pages 44-45).
Files: [Example_4_9_AdditiveBlending.pde](Example_4_9_AdditiveBlending.pde) (main), [ParticleSystem.pde](ParticleSystem.pde), [Particle.pde](Particle.pde) and [data/texture.png](data/texture.png) (same as Example 4.8).

```powershell
Invoke-Sketch 04_ParticleSystems\sketches\Example_4_9_AdditiveBlending
```

## What it does

The smoke of [Example 4.8](../Example_4_8_ImageTexture/NOTES.md), but **glowing**: where many particles overlap, the column turns bright white, like a light beam or a flame. Wind still follows the mouse.

(The book only shows `setup()` and the `blendMode()` call; the rest is Example 4.8 with 5 particles per frame instead of 2, so there's more overlap to glow.)

## Blend modes

What happens when you draw a pixel on top of another one?

- **Normal** (default): you see the top layer. With alpha, Processing mixes a percentage of the background with the new color (alpha compositing).
- **Additive**: the color values are **added** (capped at 255). Every overlapping layer makes it **brighter**. That gives the "space-age glow", made famous by Robert Hodgin's *Magnetosphere* (which became the iTunes visualizer).

## The code

```java
size(640, 360, P2D);   // the P2D (OpenGL) renderer
...
blendMode(ADD);        // before drawing anything
background(0);         // the glow needs a black / dark background
```

- **P2D**: the book says additive blending needs P2D or P3D. (Newer Processing also supports `blendMode(ADD)` in the default renderer, but P2D is faster with many images.)
- **Black background**: adding to white stays white, so there's nothing to see.

## Key idea

**`blendMode(ADD)`: overlapping colors add up and glow.** Use it on a dark background.

## Things to try

- Comment out `blendMode(ADD)` and compare with Example 4.8.
- Add more particles per frame (10, 20). When does everything just become white?
- Give the particles a color: `tint(255, 120, 40, lifespan)`.

## Related exercises (do them yourself!)

- **Exercise 4.13:** use `tint()` with additive blending for a rainbow effect.
- **Exercise 4.14:** try other modes: `SUBTRACT`, `LIGHTEST`, `DARKEST`, `DIFFERENCE`, `EXCLUSION`, `MULTIPLY`.
