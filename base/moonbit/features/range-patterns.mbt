fn grade(score : Int) -> String {
  match score {
    90..=100 => "A"
    80..=89 => "B"
    0..=79 => "C"
    _ => "C"
  }
}

fn main {
  println("\{grade(95)} \{grade(80)} \{grade(65)}")
}
