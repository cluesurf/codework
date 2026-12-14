struct Point {
  x : Int
  y : Int
} derive(Eq, Hash, Show)

fn main {
  let a : Point = { x: 3, y: 4 }
  let b : Point = { x: 3, y: 4 }
  let moved = { ..a, y: 9 }
  println("\{a == b} \{moved}")
}
