/*@ requires n >= 0;
  @ assigns \nothing;
  @ ensures \result >= 1;
  @ ensures n == 0 ==> \result == 1;
  @*/
int count_digits(int n) {
  int digits = 0;
  /*@ loop invariant n >= 0 && digits >= 0;
    @ loop assigns n, digits;
    @ loop variant n;
    @*/
  do {
    n /= 10;
    digits++;
  } while (n > 0);
  return digits;
}
