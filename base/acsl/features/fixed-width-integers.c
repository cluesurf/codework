#include <stdint.h>
/*@ assigns \nothing;
  @ ensures \result == 11;
  @*/
size_t check_widths(void) {
  int8_t small = 127;
  uint16_t port = 65535U;
  int64_t counter = 1000000000000LL;
  //@ assert sizeof(small) == 1 && sizeof(port) == 2 && sizeof(counter) == 8;
  return sizeof(small) + sizeof(port) + sizeof(counter);
}
