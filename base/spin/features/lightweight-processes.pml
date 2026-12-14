proctype MulWorker(int a; int b; chan parent) {
  parent ! (a * b)
}

init {
  chan reply = [2] of { int };
  int r1; int r2;
  run MulWorker(6, 7, reply);
  run MulWorker(3, 5, reply);
  reply ? r1;
  reply ? r2;
  assert(r1 + r2 == 57)
}
