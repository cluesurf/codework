#include <stdint.h>
typedef union {
  float f;
  uint32_t bits;
} FloatBits;
/*@ assigns \nothing;
  @ ensures \result == 0x3F800000U;
  @*/
uint32_t float_one_bits(void) {
  FloatBits fb;
  fb.f = 1.0f;
  return fb.bits;
}
