spec "graph-acyclicity" {
  version "0.1.0"
}

use "@specforge/formal"

type node "Directed graph vertex with edge relation next" {
  status verified
}

invariant acyclic_graph "No node reaches itself via transitive next edges" {
  status   verified
  rule     "no n: node | n in n.^next"

  verify formal "bounded scope 4 search yields a cyclic counterexample witness"
}
