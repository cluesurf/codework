// Full-line comment explaining double_value.
//@ requires -1000000 <= n <= 1000000;
//@ assigns \nothing;
//@ ensures \result == 2 * n;
int double_value(int n) {
  return n * 2; // Multiply n by 2.
}
