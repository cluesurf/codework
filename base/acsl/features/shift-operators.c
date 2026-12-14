#include <stdint.h>
/*@ assigns \nothing;
  @ ensures \result == 12;
  @*/
int shift_demo(void) {
  int left = 3 << 2;
  int arith_right = (-16) >> 2;
  uint32_t logic_right = ((uint32_t)(-16)) >> 2;
  //@ assert left == 12 && arith_right == -4 && logic_right == 1073741820U;
  return left;
}
