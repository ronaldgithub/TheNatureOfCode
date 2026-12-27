"""Split 'The Nature of Code' PDF into one PDF per chapter folder.

Usage (from the repo root):
    python -W ignore tools/split_pdf.py

Page ranges are derived from the PDF's own bookmarks (level-2 entries).
Each chapter PDF keeps the bookmarks of its own sections.
A NOTES.md template is created per chapter, but only if it does not exist yet,
so your own notes are never overwritten. Safe to run again.
"""
from pathlib import Path

import fitz  # PyMuPDF

ROOT = Path(__file__).resolve().parent.parent
SOURCE = ROOT / "Doc" / "The Nature Of Code Shiffman.pdf"

# Level-2 bookmark title -> (folder, output file name, gets NOTES.md + sketches/)
SECTIONS = [
    ("Dedication", "00_FrontMatter", "FrontMatter.pdf", False),
    ("Introduction", "00_Introduction", "Introduction.pdf", True),
    ("Chapter 1. Vectors", "01_Vectors", "Vectors.pdf", True),
    ("Chapter 2. Forces", "02_Forces", "Forces.pdf", True),
    ("Chapter 3. Oscillation", "03_Oscillation", "Oscillation.pdf", True),
    ("Chapter 4. Particle Systems", "04_ParticleSystems", "ParticleSystems.pdf", True),
    ("Chapter 5. Physics Libraries", "05_PhysicsLibraries", "PhysicsLibraries.pdf", True),
    ("Chapter 6. Autonomous Agents", "06_AutonomousAgents", "AutonomousAgents.pdf", True),
    ("Chapter 7. Cellular Automata", "07_CellularAutomata", "CellularAutomata.pdf", True),
    ("Chapter 8. Fractals", "08_Fractals", "Fractals.pdf", True),
    ("Chapter 9. The Evolution of Code", "09_EvolutionOfCode", "EvolutionOfCode.pdf", True),
    ("Chapter 10. Neural Networks", "10_NeuralNetworks", "NeuralNetworks.pdf", True),
    ("Further Reading", "11_FurtherReading", "FurtherReading.pdf", False),
]

NOTES_TEMPLATE = """# {title}

Source: [{pdf}]({pdf}) (pages {start}-{end} of the full book)

## Sections
{sections}

## Key concepts
-

## Examples typed in / run
-

## Exercises done
-

## Questions / things to revisit
-
"""


def main() -> None:
    doc = fitz.open(SOURCE)
    toc = doc.get_toc()  # [level, title, page(1-based)]

    starts = {title: page for level, title, page in toc if level == 2}
    ordered = [(name, starts[name]) for name, *_ in SECTIONS]
    ordered[0] = (ordered[0][0], 1)  # front matter includes the cover page
    total = 0

    for i, (name, folder, filename, is_chapter) in enumerate(SECTIONS):
        start = ordered[i][1]
        end = ordered[i + 1][1] - 1 if i + 1 < len(ordered) else doc.page_count

        out_dir = ROOT / folder
        out_dir.mkdir(exist_ok=True)

        part = fitz.open()
        part.insert_pdf(doc, from_page=start - 1, to_page=end - 1)
        # Keep this chapter's bookmarks, rebased to the new page numbers.
        sub_toc = [
            [lvl - 1, t, p - start + 1]
            for lvl, t, p in toc
            if lvl >= 2 and start <= p <= end
        ]
        if sub_toc and sub_toc[0][0] == 1:
            part.set_toc(sub_toc)
        part.save(out_dir / filename, garbage=3, deflate=True)
        part.close()

        pages = end - start + 1
        total += pages
        print(f"{folder}/{filename:<22} pages {start:>3}-{end:>3} ({pages} p)")

        if is_chapter:
            (out_dir / "sketches").mkdir(exist_ok=True)
            notes = out_dir / "NOTES.md"
            if not notes.exists():
                headings = [
                    t for lvl, t, p in toc if lvl == 3 and start <= p <= end
                ]
                notes.write_text(
                    NOTES_TEMPLATE.format(
                        title=name,
                        pdf=filename,
                        start=start,
                        end=end,
                        sections="\n".join(f"- [ ] {h}" for h in headings) or "-",
                    ),
                    encoding="utf-8",
                )

    print(f"Total pages: {total} / {doc.page_count}")


if __name__ == "__main__":
    main()
