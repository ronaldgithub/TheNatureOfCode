# The Nature of Code — my learning journey

Working through *The Nature of Code* by Daniel Shiffman (1st edition, Processing/Java), one chapter at a time. Each chapter has its own folder with the chapter PDF, my notes and my Processing sketches.

## Progress

| # | Chapter | Folder | Status |
|---|---|---|---|
| I | Introduction (randomness, Perlin noise) | [00_Introduction](00_Introduction/NOTES.md) | ▶ in progress |
| 1 | Vectors | [01_Vectors](01_Vectors/NOTES.md) | ▶ in progress |
| 2 | Forces | [02_Forces](02_Forces/NOTES.md) | ▶ in progress |
| 3 | Oscillation | [03_Oscillation](03_Oscillation/NOTES.md) | ▶ in progress |
| 4 | Particle Systems | [04_ParticleSystems](04_ParticleSystems/NOTES.md) | ▶ in progress |
| 5 | Physics Libraries (Box2D, toxiclibs) | [05_PhysicsLibraries](05_PhysicsLibraries/NOTES.md) | ▶ in progress |
| 6 | Autonomous Agents | [06_AutonomousAgents](06_AutonomousAgents/NOTES.md) | ▶ in progress |
| 7 | Cellular Automata | [07_CellularAutomata](07_CellularAutomata/NOTES.md) | ▶ in progress |
| 8 | Fractals | [08_Fractals](08_Fractals/NOTES.md) | ▶ in progress |
| 9 | The Evolution of Code (genetic algorithms) | [09_EvolutionOfCode](09_EvolutionOfCode/NOTES.md) | ▶ in progress |
| 10 | Neural Networks | [10_NeuralNetworks](10_NeuralNetworks/NOTES.md) | ▶ in progress |

Legend: ☐ not started · ▶ in progress · ☑ done

## Folder layout

```
NN_ChapterName/
├── ChapterName.pdf     # this chapter only (local, not in git)
├── NOTES.md            # section checklist, key concepts, exercises, questions
└── sketches/
    ├── Example_1_2_BouncingBall/
    │   └── Example_1_2_BouncingBall.pde
    └── Exercise_1_3_Bouncing3D/
        └── Exercise_1_3_Bouncing3D.pde
```

- `00_FrontMatter/` and `11_FurtherReading/` only hold the preface/TOC and the reading list/index PDFs.
- `Doc/` holds the full original book PDF.
- `tools/split_pdf.py` regenerates all chapter PDFs.

### Sketch naming

- Book examples: `Example_<chapter>_<number>_<ShortName>` (Introduction uses `I`, e.g. `Example_I_1_RandomWalk`)
- Exercises: `Exercise_<chapter>_<number>_<ShortName>`
- My own experiments: `Sketch_<ShortName>`

A Processing sketch folder **must** have the same name as its main `.pde` file.

## Running a sketch

1. Install [Processing](https://processing.org/download) (3.x or 4.x).
2. In Processing: *File → Open…* and pick the main `.pde` inside a sketch folder.
3. Press ▶ Run.

Chapter 5 needs extra libraries (*Sketch → Import Library → Manage Libraries*): **Box2D for Processing** and **toxiclibs**.

## Regenerating the chapter PDFs

The PDFs are git-ignored. On a fresh clone, put the book in `Doc/The Nature Of Code Shiffman.pdf` and run:

```
pip install pymupdf
python -W ignore tools/split_pdf.py
```

The script reads the page ranges from the PDF's bookmarks. It never overwrites an existing `NOTES.md`.

## Resources

- Book website (2nd edition, p5.js): https://natureofcode.com
- 1st edition example code (Processing): https://github.com/nature-of-code/noc-examples-processing
- The Coding Train videos (Daniel Shiffman): https://thecodingtrain.com
