#include <stdbool.h>
/*@ assigns \nothing;
  @ ensures \result == 1;
  @*/
int check_booleans(void) {
  bool is_ready = true;
  bool has_error = false;
  //@ assert (is_ready && !has_error) && !(!is_ready || has_error);
  return (is_ready && !has_error) ? 1 : 0;
}
