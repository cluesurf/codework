proctype Producer(chan ch) {
  ch ! 21
}

init {
  chan ch = [1] of { int };
  int val;
  run Producer(ch);
  ch ? val;
  assert(val * 2 == 42)
}
