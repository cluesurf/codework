module bounded_model_finding {
  pure val Nodes: Set[int] = 0.to(3)

  var next: int -> Set[int]

  action init = {
    nondet edges = setOfMaps(Nodes, Nodes.powerset()).oneOf()
    next' = edges
  }

  action step = { next' = next }

  pure def stepReach(edges: int -> Set[int], frontier: Set[int]): Set[int] =
    frontier.fold(Set(), (acc, u) => acc.union(edges.get(u)))

  val acyclic: bool = Nodes.forall(n => {
    val r1 = next.get(n)
    val r2 = r1.union(stepReach(next, r1))
    val r3 = r2.union(stepReach(next, r2))
    val r4 = r3.union(stepReach(next, r3))
    not(r4.contains(n))
  })
}
