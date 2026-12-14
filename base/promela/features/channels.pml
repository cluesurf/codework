chan ch = [1] of { int };

proctype Producer() {
  ch ! 21;
}

init {
  int received;
  run Producer();
  ch ? received;
  assert(received * 2 == 42);
}
