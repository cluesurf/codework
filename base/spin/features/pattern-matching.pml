mtype = { PERFECT, STRONG, PASSING, RETRY };

inline classifyScore(score, out) {
  if
  :: score == 100 -> out = PERFECT
  :: score >= 80 && score <= 99 -> out = STRONG
  :: score >= 60 && score <= 79 -> out = PASSING
  :: else -> out = RETRY
  fi
}

init {
  mtype g1; mtype g2; mtype g3; mtype g4;
  classifyScore(100, g1); classifyScore(88, g2);
  classifyScore(65, g3); classifyScore(42, g4);
  assert(g1 == PERFECT && g2 == STRONG && g3 == PASSING && g4 == RETRY)
}
