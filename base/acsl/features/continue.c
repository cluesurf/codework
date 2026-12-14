/*@ assigns \nothing;
  @ ensures \result == 12;
  @*/
int sum_positives(void) {
  const int items[5] = { 3, -1, 4, -2, 5 };
  int total = 0;
  /*@ loop invariant 0 <= i <= 5 && total >= 0;
    @ loop assigns i, total;
    @ loop variant 5 - i;
    @*/
  for (int i = 0; i < 5; i++) {
    if (items[i] < 0) {
      continue;
    }
    total += items[i];
  }
  return total;
}
