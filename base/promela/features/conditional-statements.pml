mtype = { pos, zero, neg };
chan log = [4] of { mtype };

inline record_sign(n, outLog) {
  if
  :: n > 0 -> outLog ! pos
  :: n == 0 -> outLog ! zero
  :: else -> outLog ! neg
  fi;
}

init {
  mtype s1, s2, s3;
  record_sign(5, log); record_sign(0, log); record_sign(-3, log);
  log ? s1; log ? s2; log ? s3;
  assert(s1 == pos && s2 == zero && s3 == neg);
}
