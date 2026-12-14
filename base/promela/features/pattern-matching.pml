mtype = { perfect, strong, passing, retry };

inline classifyScore(score, tier) {
  if
  :: score == 100 -> tier = perfect
  :: score >= 80 && score <= 99 -> tier = strong
  :: score >= 60 && score <= 79 -> tier = passing
  :: else -> tier = retry
  fi;
}

init {
  mtype t1, t2, t3, t4;
  classifyScore(100, t1); classifyScore(88, t2);
  classifyScore(65, t3); classifyScore(42, t4);
  assert(t1 == perfect && t2 == strong && t3 == passing && t4 == retry);
}
