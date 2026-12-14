int base = 10;

proctype AddBase(int x; chan out) {
  out ! (x + base)
}

init {
  int base = 100;
  chan reply = [1] of { int };
  int res;
  run AddBase(5, reply);
  reply ? res;
  assert(res == 15 && base == 100)
}
