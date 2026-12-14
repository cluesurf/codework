#include <limits.h>
/*@ requires x > INT_MIN;
  @ assigns \nothing;
  @ ensures \result >= 0 && (\result == x || \result == -x);
  @*/
int abs_val(int x) {
  return x < 0 ? -x : x;
}
