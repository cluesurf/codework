/*@ lemma even_range_sum:
  @   \sum(1, 5, \lambda integer k; 2 * k) == 30;
  @*/
/*@ assigns \nothing;
  @ ensures \result == 30;
  @*/
int sum_step_two(void) {
  int total = 0;
  /*@ loop invariant 2 <= v <= 12 && v % 2 == 0;
    @ loop assigns v, total;
    @ loop variant 12 - v;
    @*/
  for (int v = 2; v <= 10; v += 2) {
    total += v;
  }
  return total;
}
