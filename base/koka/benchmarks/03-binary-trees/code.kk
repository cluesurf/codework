pub type tree
  Leaf
  Node(left : tree, right : tree)

pub fun make-tree(depth : int) : div tree
  if depth <= 0 then Leaf
  else Node(make-tree(depth - 1), make-tree(depth - 1))

pub fun check-tree(t : tree) : int
  match t
    Leaf -> 1
    Node(l, r) -> 1 + check-tree(l) + check-tree(r)

pub fun pow2(n : int) : int
  var acc := 1
  for(1, n) fn(_)
    acc := acc * 2
  acc

pub fun sum-trees(depth : int, iterations : int) : div int
  var total := 0
  for(1, iterations) fn(_)
    total := total + check-tree(make-tree(depth))
  total
