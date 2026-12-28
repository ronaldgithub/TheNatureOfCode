# Example 8.9: Simple L-system sentence generation

Book: *The Nature of Code* (1st ed.), Chapter 8 Fractals, 8.6 (Fractals.pdf, pages 28-31).
Files: [Example_8_9_SimpleLSystem.pde](Example_8_9_SimpleLSystem.pde).

```powershell
Invoke-Sketch 08_Fractals\sketches\Example_8_9_SimpleLSystem
```

## What it does

The window shows the "sentence" of an L-system: at first just `A`. Each click applies the rules once: `AB`, `ABA`, `ABAAB`, `ABAABABA`, ... The sentence grows quickly and soon fills the window. Each generation is also printed in the console.

(The book only prints to the console; showing the sentence in the window is added.)

## What is an L-system?

Aristid Lindenmayer, a botanist (1968), made a grammar to model how plants grow. An L-system has three parts:

- **Alphabet**: the characters you may use (here `A` and `B`).
- **Axiom**: the starting sentence, generation 0 (here `A`).
- **Rules**: each rule says what a character becomes, "predecessor -> successor". Here:
  - `A -> AB`
  - `B -> A`

Every generation, **all** characters are replaced at the same time. This is Lindenmayer's original system for the growth of algae.

```
Generation 0: A
Generation 1: AB
Generation 2: ABA
Generation 3: ABAAB
Generation 4: ABAABABA
```

(The lengths 1, 2, 3, 5, 8, 13, ... are the Fibonacci numbers.)

## The code step by step

```java
String next = "";
for (int i = 0; i < current.length(); i++) {
  char c = current.charAt(i);
  if (c == 'A') {
    next += "AB";
  } else if (c == 'B') {
    next += "A";
  }
}
current = next;
```

- `charAt(i)` gives the character at position `i`. A `char` is written with single quotes (`'A'`), a String with double quotes (`"AB"`).
- Again a **separate** "next" (like the Game of Life and the Koch curve), because every character must be replaced based on the **old** sentence.

### StringBuffer

The sentence grows exponentially: 233 characters at generation 11, over 46,000 at generation 22. A Java `String` is **immutable**: `next += "AB"` makes a brand new String each time, copying everything. A `StringBuffer` can grow without copying:

```java
StringBuffer next = new StringBuffer();
next.append("AB");
current = next.toString();
```

This sketch keeps `+=` as in Example 8.9. Example 8.10 uses StringBuffer.

## Key idea

An L-system is a starting sentence plus replacement rules, applied to every character at once each generation. It's recursion on **text**. The next example turns the characters into drawing commands.

## Things to try

- Change the rules to `A -> ABA` and `B -> BBB`. That's the Cantor set as text! (A = draw, B = move without drawing.)
- Make a third character with its own rule, e.g. `A -> AC`, `B -> A`, `C -> B`.
- Switch to StringBuffer and click until generation 25. Compare how long each click takes with `+=` (print `millis()` before and after).
- Print only `current.length()` instead of the whole sentence. Can you spot the pattern in the numbers?
