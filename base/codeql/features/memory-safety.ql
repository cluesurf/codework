// Relational evaluation operates on immutable values with zero raw pointers.
predicate vec(int idx, int val) {
  idx = 0 and val = 10 or
  idx = 1 and val = 20 or
  idx = 2 and val = 30
}

predicate updatedVec(int idx, int val) {
  vec(idx, val) and idx != 1
  or
  idx = 1 and val = 25
}

select sum(int i, int v | vec(i, v) | v), sum(int i, int v | updatedVec(i, v) | v)
