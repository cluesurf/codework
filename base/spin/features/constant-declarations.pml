#define MAX_RETRIES 3

inline totalAttempts(extra, out) {
  out = MAX_RETRIES + (extra)
}

init {
  int total;
  totalAttempts(2, total);
  assert(total == 5)
}
