#include "code.h"

/*@ assigns \nothing;
  @ ensures \result == 1;
  @*/
int verify_sorted_insert(void) {
  int sample[3] = { 1, 3, 5 };
  int out_head[4];
  int out_mid[4];
  int out_tail[4];

  /*@ assert Sorted(sample, 3); */

  insert_sorted(sample, 3, 0, out_head);
  /*@ assert Sorted(out_head, 4); */

  insert_sorted(sample, 3, 3, out_mid);
  /*@ assert Sorted(out_mid, 4); */

  insert_sorted(sample, 3, 6, out_tail);
  /*@ assert Sorted(out_tail, 4); */

  return 1;
}
