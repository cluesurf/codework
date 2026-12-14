re 0.1 compact
unit @tuples

fn @middle(%triple: (int, int, int)) -> int {
  return match %triple {
    (_, %y, _) => %y
  }
}

fn @demo() -> int {
  return @middle((10, 20, 30))
}
