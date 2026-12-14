pub type Point {
  Point(x: Int, y: Int)
}

pub fn unpack() -> #(Int, Int, String, Int) {
  let Point(x, y) = Point(3, 4)
  let #(name, score) = #("Ada", 42)
  #(x, y, name, score)
}
