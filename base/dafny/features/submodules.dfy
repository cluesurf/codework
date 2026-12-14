module Math {
  function Square(x: int): int {
    x * x
  }

  module Test {
    import Math

    method {:test} TestSquare() {
      expect Math.Square(5) == 25;
    }
  }
}

module App {
  import Math

  method Main() {
    assert Math.Square(5) == 25;
    print Math.Square(5), "\n";
  }
}
