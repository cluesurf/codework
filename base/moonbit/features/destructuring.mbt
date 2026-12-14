struct Point {
  x : Int
  y : Int
}

fn main {
  let point : Point = { x: 3, y: 4 }
  let { x, y } = point
  let (name, score) = ("Ada", 42)
  println("\{x} \{y} \{name} \{score}")
}
