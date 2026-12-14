mtype = { POS, ZERO, NEG };
chan log = [4] of { mtype };

inline record_sign(n) {
  if
  :: n > 0 -> log ! POS
  :: n == 0 -> log ! ZERO
  :: else -> log ! NEG
  fi
}

init {
  mtype tag;
  record_sign(-5);
  log ? tag;
  assert(tag == NEG)
}
