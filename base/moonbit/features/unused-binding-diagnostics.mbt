fn compute_area(width : Int, height : Int) -> Int {
  // Leaving `let extra = width + height` unread triggers warning 0002 (unused variable).
  let _ = width + height
  width * height
}

fn main {
  println(compute_area(6, 7))
}
