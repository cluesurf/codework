fn classify_score(score : Int) -> String {
  match score {
    100 => "perfect"
    80..=99 => "strong"
    60..=79 => "passing"
    _ => "retry"
  }
}

fn main {
  println("\{classify_score(100)} \{classify_score(88)} \{classify_score(65)} \{classify_score(42)}")
}
