// Run: frama-c -eva -warn-unsigned-overflow lint_target.c
#include <stdbool.h>
/*@ assigns \nothing;
  @ ensures \result == (flag ? 1 : 0);
  @*/
int lint_example(bool flag) {
  int unused_temp = 5;
  if (flag == true) {
    return 1;
  }
  return 0;
}
