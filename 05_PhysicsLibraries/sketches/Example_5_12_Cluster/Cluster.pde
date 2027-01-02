class Cluster {

  ArrayList<Node> nodes;
  // The rest length between all the nodes
  float diameter;

  Cluster(int n, float d, Vec2D center) {
    nodes = new ArrayList<Node>();
    diameter = d;

    for (int i = 0; i < n; i++) {
      // If all Nodes start at exactly the same location, the springs can't
      // tell which way to push. So we add a small random vector to each.
      Node node = new Node(center.add(Vec2D.randomVector()));
      nodes.add(node);
      physics.addParticle(node);
    }

    // Connect every node to every other node, exactly once:
    // node 0 to 1,2,3,...  node 1 to 2,3,...  node 2 to 3,...
    for (int i = 0; i < nodes.size()-1; i++) {
      VerletParticle2D ni = nodes.get(i);
      // Look how we start j at i + 1: no node connects to itself,
      // and no connection is made twice
      for (int j = i+1; j < nodes.size(); j++) {
        VerletParticle2D nj = nodes.get(j);
        // The spring connects nodes ni and nj
        physics.addSpring(new VerletSpring2D(ni, nj, diameter, 0.01));
      }
    }
  }

  void display() {
    // The connections (the same double loop)
    stroke(0, 50);
    for (int i = 0; i < nodes.size()-1; i++) {
      Node ni = nodes.get(i);
      for (int j = i+1; j < nodes.size(); j++) {
        Node nj = nodes.get(j);
        line(ni.x, ni.y, nj.x, nj.y);
      }
    }
    // The nodes
    for (Node n : nodes) {
      n.display();
    }
  }
}
