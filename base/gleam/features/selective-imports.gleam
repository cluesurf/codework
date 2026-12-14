import stats.{max, min}

pub fn bounds() -> #(Int, Int) {
  // Only `min` and `max` enter unqualified scope;
  // referencing `abs(-3)` without importing or qualifying it fails to compile.
  #(min(3, 7), max(3, 7))
}
