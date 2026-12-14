#include <stdint.h>
volatile uint32_t status_register;
/*@ volatile status_register reads read_status writes write_status; */
/*@ assigns status_register;
  @*/
uint32_t pulse_status(void) {
  status_register = 0x1U;
  status_register = 0x2U;
  uint32_t first = status_register;
  uint32_t second = status_register;
  return first | second;
}
