#include <stddef.h>
/*@ assigns \nothing;
  @ ensures \result == 30;
  @*/
int pointer_offset(void) {
  int values[4] = { 10, 20, 30, 40 };
  int *ptr = &values[0];
  int third = *(ptr + 2);
  ptrdiff_t diff = (ptr + 3) - ptr;
  //@ assert third == 30 && diff == 3;
  return third;
}
