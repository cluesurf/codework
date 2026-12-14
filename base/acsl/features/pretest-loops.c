/*@ requires n >= 1;
  @ assigns \nothing;
  @ ensures n == 1 ==> \result == 0;
  @*/
int halvings(int n) {
  int steps = 0;
  /*@ loop invariant n >= 1 && steps >= 0;
    @ loop assigns n, steps;
    @ loop variant n;
    @*/
  while (n > 1) {
    n /= 2;
    steps++;
  }
  return steps;
}
