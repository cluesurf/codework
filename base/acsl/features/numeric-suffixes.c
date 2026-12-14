#include <stdint.h>
/*@ assigns \nothing;
  @ ensures \result == 1255;
  @*/
int64_t suffixed_values(void) {
  uint8_t small = 255U;
  int64_t wide = 1000LL;
  float ratio = 0.5f;
  //@ assert small == 255 && wide == 1000 && ratio == 0.5;
  return wide + small;
}
