sig Node {
  next: set Node
}

assert acyclic {
  no n: Node | n in n.^next
}

// Bounded SAT solver searches all graphs up to 4 nodes for a cycle
check acyclic for 4
