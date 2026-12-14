type Node {
  label : String,
  items : Array(Number)
}

module Equality {
  fun compareNodes : Bool {
    let left = { label: "a", items: [1, 2] }
    let right = { label: "a", items: [1, 2] }
    left == right
  }
}
