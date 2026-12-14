inline clamp(value, low, high, out) {
  if
  :: value < low -> { out = low }
  :: value > high -> { out = high }
  :: else -> { out = value }
  fi
}

init {
  int r;
  clamp(15, 0, 10, r);
  assert(r == 10)
}
