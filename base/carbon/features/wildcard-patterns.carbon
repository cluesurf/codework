library "wildcard_patterns";

fn Middle[A:! type, B:! type, C:! type](triple: (A, B, C)) -> B {
  match (triple) {
    case (_: A, middle: B, _: C) => {
      return middle;
    }
  }
}

fn VerifyWildcard() -> (i32, String) {
  return (Middle((1, 42, 9)), Middle(("a", "b", "c")));
}
