string *record_sign(int n, string *log) {
  if (n > 0) {
    log += ({ "pos" });
  } else if (n == 0) {
    log += ({ "zero" });
  } else {
    log += ({ "neg" });
  }
  return log;
}
