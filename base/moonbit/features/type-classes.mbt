trait Printable {
  render(Self) -> String
}

impl Printable for Int with render(self) {
  self.to_string()
}

impl Printable for Bool with render(self) {
  if self { "true" } else { "false" }
}

fn[A : Printable, B : Printable] format_pair(left : A, right : B) -> String {
  "\{left.render()}, \{right.render()}"
}

fn main {
  println(format_pair(7, true))
}
