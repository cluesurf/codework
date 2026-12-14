module math_internal {
  pure def clamp(x: int, lo: int, hi: int): int =
    if (x < lo) lo else if (x > hi) hi else x
}

module prelude {
  import math_internal.clamp
  export math_internal.clamp
}

module reexports {
  import prelude.clamp

  run reexportTest = {
    assert(clamp(15, 0, 10) == 10 and clamp(-2, 0, 10) == 0)
  }
}
