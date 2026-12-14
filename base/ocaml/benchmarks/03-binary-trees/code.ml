type tree =
  | Leaf
  | Node of tree * tree

let rec make_tree depth =
  if depth <= 0 then Leaf
  else Node (make_tree (depth - 1), make_tree (depth - 1))

let rec check_tree = function
  | Leaf -> 1
  | Node (l, r) -> 1 + check_tree l + check_tree r

let sum_trees depth iterations =
  let total = ref 0 in
  for _ = 1 to iterations do
    total := !total + check_tree (make_tree depth)
  done;
  !total
