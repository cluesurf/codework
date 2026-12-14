module math {
  proc square(x: int): int {
    return x * x;
  }

  module test {
    import super.square;

    proc run() {
      assert(square(5) == 25);
      writeln("math.test passed");
    }
  }
}

module Main {
  import math;

  proc main() {
    assert(math.square(5) == 25);
    writeln(math.square(5));
    math.test.run();
  }
}
