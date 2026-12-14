module MathInternal {
  function Clamp(x: int, lo: int, hi: int): int
    requires lo <= hi
  {
    if x < lo then lo else if x > hi then hi else x
  }
}

module Prelude {
  import MathInternal

  export
    reveals Clamp

  function Clamp(x: int, lo: int, hi: int): int
    requires lo <= hi
  {
    MathInternal.Clamp(x, lo, hi)
  }
}

module App {
  import Prelude

  method Main() {
    assert Prelude.Clamp(15, 0, 10) == 10;
    assert Prelude.Clamp(-2, 0, 10) == 0;
    print Prelude.Clamp(15, 0, 10), ", ", Prelude.Clamp(-2, 0, 10), "\n";
  }
}
