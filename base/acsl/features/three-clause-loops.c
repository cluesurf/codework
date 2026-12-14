/*@ assigns \nothing;
  @ ensures \result == 127;
  @*/
int sum_powers_of_two(void) {
  int total = 0;
  /*@ loop invariant x >= 1 && total == x - 1;
    @ loop assigns x, total;
    @ loop variant 128 - x;
    @*/
  for (int x = 1; x < 100; x *= 2) {
    total += x;
  }
  return total;
}
