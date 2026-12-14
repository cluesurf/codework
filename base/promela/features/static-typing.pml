chan out = [1] of { int };

proctype lineTotal(int unitPrice; int quantity) {
  out ! (unitPrice * quantity);
}

init {
  int total;
  run lineTotal(15, 3);
  out ? total;
  assert(total == 45);
}
