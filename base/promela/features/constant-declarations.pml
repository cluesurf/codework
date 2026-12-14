#define MAX_RETRIES 3

inline totalAttempts(extra, out) {
  out = MAX_RETRIES + extra;
}

init {
  int attempts;
  totalAttempts(2, attempts);
  assert(attempts == 5);
}
