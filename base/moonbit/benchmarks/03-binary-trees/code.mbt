pub enum Tree {
  Leaf
  Node(Tree, Tree)
}

pub fn make_tree(depth : Int) -> Tree {
  if depth <= 0 {
    Leaf
  } else {
    Node(make_tree(depth - 1), make_tree(depth - 1))
  }
}

pub fn check_tree(tree : Tree) -> Int64 {
  match tree {
    Leaf => 1L
    Node(left, right) => 1L + check_tree(left) + check_tree(right)
  }
}

pub fn run_depth(depth : Int, iterations : Int64) -> Int64 {
  let mut total : Int64 = 0L
  for i = 0L; i < iterations; i = i + 1L {
    let tree = make_tree(depth)
    total = total + check_tree(tree)
  }
  total
}
