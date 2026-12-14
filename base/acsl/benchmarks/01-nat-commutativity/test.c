#include "code.h"

/*@ lemma add_right_identity:
  @   \forall integer a; a >= 0 ==> add_spec(a, 0) == a;
  @*/

/*@ lemma add_commutative:
  @   \forall integer a, b; a >= 0 && b >= 0 ==>
  @     add_spec(a, b) == add_spec(b, a);
  @*/

/*@ requires 0 <= a <= 1000;
  @ requires 0 <= b <= 1000;
  @ assigns \nothing;
  @ ensures \result == 1;
  @*/
int verify_nat_laws(int a, int b) {
  int sum_ab = add_nat(a, b);
  int sum_ba = add_nat(b, a);
  int sum_zero = add_nat(a, 0);

  /*@ assert sum_ab == sum_ba; */
  /*@ assert sum_zero == a; */

  return (sum_ab == sum_ba) && (sum_zero == a);
}
