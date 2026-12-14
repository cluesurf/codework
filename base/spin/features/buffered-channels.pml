init {
  chan buf = [2] of { int };
  int first; int second;
  buf ! 10;
  buf ! 20;
  buf ? first;
  buf ? second;
  assert(first == 10 && second == 20)
}
