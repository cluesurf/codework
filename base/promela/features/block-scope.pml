int total = 10;
int innerTotal = 0;

proctype innerBlock() {
  int total = 25;
  innerTotal = total;
  assert(total == 25);
}

init {
  pid p = run innerBlock();
  (_nr_pr == 1);
  assert(innerTotal == 25 && total == 10);
}
