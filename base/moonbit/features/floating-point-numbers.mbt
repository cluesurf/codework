fn circle_area(radius : Double) -> Double {
  3.141592653589793 * radius * radius
}

fn main {
  let pos_inf = 1.0 / 0.0
  let not_a_num = 0.0 / 0.0
  println("area=\{circle_area(2.5)}")
  println("inf=\{pos_inf} is_nan=\{not_a_num.is_nan()} nan_eq=\{not_a_num == not_a_num}")
}
