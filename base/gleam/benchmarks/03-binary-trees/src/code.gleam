import gleam/int
import gleam/list

type Tree {
  Leaf
  Branch(left: Tree, right: Tree)
}

fn make_tree(depth: Int) -> Tree {
  case depth <= 0 {
    True -> Leaf
    False -> Branch(make_tree(depth - 1), make_tree(depth - 1))
  }
}

fn check_tree(tree: Tree) -> Int {
  case tree {
    Leaf -> 1
    Branch(left, right) -> 1 + check_tree(left) + check_tree(right)
  }
}

fn sum_iterations(depth: Int, remaining: Int, acc: Int) -> Int {
  case remaining <= 0 {
    True -> acc
    False -> sum_iterations(depth, remaining - 1, acc + check_tree(make_tree(depth)))
  }
}

fn collect_depths(
  depth: Int,
  max_depth: Int,
  min_depth: Int,
  acc: List(#(Int, Int, Int)),
) -> List(#(Int, Int, Int)) {
  case depth > max_depth {
    True -> list.reverse(acc)
    False -> {
      let iterations = int.bitwise_shift_left(1, max_depth - depth + min_depth)
      let total = sum_iterations(depth, iterations, 0)
      collect_depths(depth + 2, max_depth, min_depth, [
        #(iterations, depth, total),
        ..acc
      ])
    }
  }
}

pub fn solve(
  requested: Int,
) -> #(Int, Int, List(#(Int, Int, Int)), Int, Int) {
  let min_depth = 4
  let max_depth = int.max(min_depth + 2, requested)
  let stretch_depth = max_depth + 1

  let stretch_check = check_tree(make_tree(stretch_depth))
  let long_lived_tree = make_tree(max_depth)
  let depth_rows = collect_depths(min_depth, max_depth, min_depth, [])
  let long_check = check_tree(long_lived_tree)

  #(stretch_depth, stretch_check, depth_rows, max_depth, long_check)
}
