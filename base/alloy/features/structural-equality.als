sig Node {
  label: one String,
  items: seq Int
}

pred structurallyEqual[a, b: Node] {
  a.label = b.label and a.items = b.items
}

assert relationEquality {
  ("a" -> (0 -> 1 + 1 -> 2)) = ("a" -> (0 -> 1 + 1 -> 2))
}

check relationEquality for 2, 4 Int
