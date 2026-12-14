module stats {
  pure def min(a: int, b: int): int = if (a < b) a else b
  pure def max(a: int, b: int): int = if (a > b) a else b
  pure def abs(x: int): int = if (x < 0) -x else x
}

module selective_imports {
  import stats.min
  import stats.max

  // stats.abs is not imported, so referencing abs(-3) here fails name resolution.
  run selectiveImportTest = assert(min(3, 7) == 3 and max(3, 7) == 7)
}
