#include "code.h"

/*@ assigns \nothing;
  @ ensures \result == 1;
  @*/
int verify_mutex_protocol(void) {
  struct MutexState proto;

  mutex_init(&proto);
  /*@ assert MutexSafe(&proto); */

  mutex_request1(&proto);
  /*@ assert MutexSafe(&proto); */

  mutex_request2(&proto);
  /*@ assert MutexSafe(&proto); */

  mutex_enter2(&proto);
  /*@ assert !(proto.loc1 == LOC_CS && proto.loc2 == LOC_CS); */

  mutex_exit2(&proto);
  /*@ assert MutexSafe(&proto); */

  mutex_enter1(&proto);
  /*@ assert !(proto.loc1 == LOC_CS && proto.loc2 == LOC_CS); */

  mutex_exit1(&proto);
  /*@ assert MutexSafe(&proto); */

  return !(proto.loc1 == LOC_CS && proto.loc2 == LOC_CS);
}
