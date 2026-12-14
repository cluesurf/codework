inline clamp(val, low, high, result) {
  if
  :: val < low -> { result = low; }
  :: val > high -> { result = high; }
  :: else -> { result = val; }
  fi;
}

init {
  int r1, r2, r3;
  clamp(-5, 0, 10, r1);
  clamp(25, 0, 10, r2);
  clamp(7, 0, 10, r3);
  assert(r1 == 0 && r2 == 10 && r3 == 7);
}
