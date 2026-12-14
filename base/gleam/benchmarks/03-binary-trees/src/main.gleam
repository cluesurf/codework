import gleam/int
import gleam/io
import gleam/list
import gleam/result

type Charlist

type Tree {
  Leaf
  Branch(left: Tree, right: Tree)
}

@external(erlang, "init", "get_plain_arguments")
fn raw_args() -> List(Charlist)

@external(erlang, "unicode", "characters_to_binary")
fn charlist_to_string(chars: Charlist) -> String

fn cli_args() -> List(String) {
  list.map(raw_args(), charlist_to_string)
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

fn run_depths(depth: Int, max_depth: Int, min_depth: Int) -> Nil {
  case depth > max_depth {
    True -> Nil
    False -> {
      let iterations = int.bitwise_shift_left(1, max_depth - depth + min_depth)
      let total = sum_iterations(depth, iterations, 0)
      io.println(
        int.to_string(iterations)
        <> "\t trees of depth "
        <> int.to_string(depth)
        <> "\t check: "
        <> int.to_string(total),
      )
      run_depths(depth + 2, max_depth, min_depth)
    }
  }
}

pub fn main() -> Nil {
  let requested = case cli_args() {
    [first, ..] -> result.unwrap(int.parse(first), 14)
    [] -> 14
  }

  let min_depth = 4
  let max_depth = int.max(min_depth + 2, requested)
  let stretch_depth = max_depth + 1

  let stretch_check = check_tree(make_tree(stretch_depth))
  io.println(
    "stretch tree of depth "
    <> int.to_string(stretch_depth)
    <> "\t check: "
    <> int.to_string(stretch_check),
  )

  let long_lived_tree = make_tree(max_depth)
  run_depths(min_depth, max_depth, min_depth)

  io.println(
    "long lived tree of depth "
    <> int.to_string(max_depth)
    <> "\t check: "
    <> int.to_string(check_tree(long_lived_tree)),
  )
}
