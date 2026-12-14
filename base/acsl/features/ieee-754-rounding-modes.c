#include <fenv.h>
/*@ lemma rounding_gap:
  @   \round_double(\Up, 1.0 / 3.0) > \round_double(\Down, 1.0 / 3.0);
  @*/
int compare_rounding(void) {
  fesetround(FE_UPWARD);
  volatile double up = 1.0 / 3.0;
  fesetround(FE_DOWNWARD);
  volatile double down = 1.0 / 3.0;
  return up > down;
}
