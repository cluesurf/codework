void recordSign(int n, StringList log) {
  if (n > 0) {
    log.append("pos");
  } else if (n == 0) {
    log.append("zero");
  } else {
    log.append("neg");
  }
}
