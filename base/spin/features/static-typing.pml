proctype LineTotal(int unitPrice; int quantity; chan out) {
  out ! (unitPrice * quantity)
}

init {
  chan ch = [1] of { int };
  int total;
  run LineTotal(15, 3, ch);
  ch ? total;
  assert(total == 45)
}
