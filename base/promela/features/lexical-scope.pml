int base = 10;
chan reply = [1] of { int };

proctype addBase(int x) {
  reply ! (x + base);
}

proctype caller() {
  int base = 100;
  int result;
  run addBase(5);
  reply ? result;
  assert(base == 100 && result == 15);
}

init {
  run caller();
}
