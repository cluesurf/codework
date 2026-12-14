module PositivityChecking

type tree =
  | Leaf : int -> tree
  | Node : list tree -> tree

let sample_tree : tree = Node [Leaf 1; Node [Leaf 2; Leaf 3]]

// Strictly negative occurrences are rejected by F*'s positivity checker
// to preserve logical soundness:
// type bad = | Wrap : (bad -> bool) -> bad
