# Example 5.12: Cluster

Book: *The Nature of Code* (1st ed.), Chapter 5 Physics Libraries, 5.19 Connected Systems Part II: Force-Directed Graph (PhysicsLibraries.pdf, pages 66-69).
Files: [Example_5_12_Cluster.pde](Example_5_12_Cluster.pde) (main), [Cluster.pde](Cluster.pde), [Node.pde](Node.pde).

```powershell
Invoke-Sketch 05_PhysicsLibraries\sketches\Example_5_12_Cluster
```

**Needs the toxiclibs library.**

## What it does

Eight dark circles start in a jumble in the center, then **spring apart** and wobble into a balanced, evenly spaced shape, with thin lines showing every connection. Each run starts from a slightly different jumble, so the final shape differs.

(The book leaves `display()` up to you; mine also draws the springs as thin gray lines.)

## A force-directed graph

"I have a bunch of things to draw and I want them neatly spread out." Instead of calculating positions, let **forces** place them: connect every node to every other node with a spring of the same rest length, and let the system settle.

## Every pair exactly once

For 4 nodes:

```
0-1  0-2  0-3
     1-2  1-3
          2-3
```

- No node connects to itself.
- No connection twice (0-1 is the same as 1-0).

So for every `i`, `j` starts at **`i+1`**:

```java
for (int i = 0; i < nodes.size()-1; i++) {
  for (int j = i+1; j < nodes.size(); j++) {
    physics.addSpring(new VerletSpring2D(nodes.get(i), nodes.get(j), diameter, 0.01));
  }
}
```

For n nodes that's n(n−1)/2 springs: 28 for 8 nodes.

## The random offset

```java
new Node(center.add(Vec2D.randomVector()))
```

If all nodes started at **exactly** the same point, a spring wouldn't know which way to push (the direction from a point to itself is undefined). A tiny random offset (a random vector of length 1) solves it. Same reason as the `random(-1, 1)` in [Example 5.6](../Example_5_6_DistanceJoint/NOTES.md).

## Key idea

**Force-directed graph: connect every node to every other node (j starts at i+1) with equal springs, and the layout organizes itself.**

## Things to try

- 3 nodes. 4 nodes. 20 nodes. What shapes do you get?
- Rest length 50.
- Lock one node at the center.

## Related exercises (do them yourself!)

- **Exercise 5.14:** use the cluster as the skeleton of a cute squishy creature. Add gravity and mouse dragging.
- **Exercise 5.15:** several clusters, connected to each other with `VerletMinDistanceSpring2D`.
