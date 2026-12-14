re 0.1 compact
unit @grading

fn @classify_score(%score: int) -> text.utf8 {
  return match %score {
    100 => "perfect"
    80..99 => "strong"
    60..79 => "passing"
    _ => "retry"
  }
}

fn @demo() -> list<text.utf8> {
  return [
    @classify_score(100),
    @classify_score(88),
    @classify_score(65),
    @classify_score(42)
  ]
}
