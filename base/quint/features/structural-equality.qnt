module structural_equality {
  type Node = { label: str, values: List[int] }

  pure val left: Node = { label: "a", values: [1, 2] }
  pure val right: Node = { label: "a", values: [1, 2] }
  pure val different: Node = { label: "a", values: [1, 3] }

  run structuralEqualityTest = {
    assert(left == right and left != different)
  }
}
