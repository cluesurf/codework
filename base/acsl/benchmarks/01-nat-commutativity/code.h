#ifndef ACSL_NAT_COMMUTATIVITY_CODE_H
#define ACSL_NAT_COMMUTATIVITY_CODE_H

/*@ axiomatic UnaryNat {
  @   logic integer add_spec(integer a, integer b);
  @   axiom add_zero_left:
  @     \forall integer b; b >= 0 ==> add_spec(0, b) == b;
  @   axiom add_succ_left:
  @     \forall integer a, b; a >= 0 && b >= 0 ==>
  @       add_spec(a + 1, b) == add_spec(a, b) + 1;
  @ }
  @*/

/*@ requires 0 <= a <= 1000;
  @ requires 0 <= b <= 1000;
  @ assigns \nothing;
  @ ensures \result == a + b;
  @ ensures \result == add_spec(a, b);
  @*/
static inline int add_nat(int a, int b) {
  int remaining = a;
  int total = b;

  /*@ loop invariant 0 <= remaining <= a;
    @ loop invariant total == b + (a - remaining);
    @ loop invariant total == add_spec(a - remaining, b);
    @ loop assigns remaining, total;
    @ loop variant remaining;
    @*/
  while (remaining > 0) {
    total = total + 1;
    remaining = remaining - 1;
  }

  return total;
}

#endif
