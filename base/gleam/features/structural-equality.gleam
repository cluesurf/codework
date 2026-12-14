pub type Node {
  Node(label: String, items: List(Int))
}

pub fn compare_nodes() -> #(Bool, Bool) {
  let left = Node("a", [1, 2])
  let right = Node("a", [1, 2])
  let different = Node("a", [1, 3])
  #(left == right, left == different)
}
