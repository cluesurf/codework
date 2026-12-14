/*@ requires 0 <= n <= 1000;
  @ assigns \nothing;
  @ ensures \result == n * (n - 1) / 2;
  @*/
int sum_up_to(int n) {
  int i = 0;
  int total = 0;
  /*@ loop invariant 0 <= i <= n;
    @ loop invariant total == i * (i - 1) / 2;
    @ loop assigns i, total;
    @ loop variant n - i;
    @*/
  while (i < n) {
    total += i;
    i++;
  }
  return total;
}
