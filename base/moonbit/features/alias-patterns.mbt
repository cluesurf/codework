fn inspect_pair(pair : (Int, Int)) -> (Int, (Int, Int)) {
  match pair {
    (x, y) as whole => (x + y, whole)
  }
}

fn main {
  println(inspect_pair((3, 7)))
  println(inspect_pair((0, 5)))
}
