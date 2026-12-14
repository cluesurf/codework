chan queue = [2] of { int };

init {
  int first, second;
  queue ! 10;
  queue ! 20;
  queue ? first;
  queue ? second;
  assert(first == 10 && second == 20);
}
