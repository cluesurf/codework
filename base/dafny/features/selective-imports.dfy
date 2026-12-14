module Stats {
  export MinMax
    reveals Min, Max

  function Min(a: int, b: int): int { if a < b then a else b }
  function Max(a: int, b: int): int { if a > b then a else b }
  function Abs(a: int): int { if a < 0 then -a else a }
}

module App {
  import opened Stats`MinMax

  method Main() {
    assert Min(3, 7) == 3;
    assert Max(3, 7) == 7;
    // Abs(-3) fails to compile because only Min and Max are in export MinMax.
    print Min(3, 7), ", ", Max(3, 7), "\n";
  }
}
