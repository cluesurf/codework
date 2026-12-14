#ifndef ACSL_SORTED_INSERT_CODE_H
#define ACSL_SORTED_INSERT_CODE_H

/*@ predicate Sorted(int *items, integer length) =
  @   \forall integer i; 0 <= i < length - 1 ==> items[i] <= items[i + 1];
  @*/

/*@ requires 0 <= length < 1000;
  @ requires \valid_read(source + (0 .. length - 1));
  @ requires \valid(target + (0 .. length));
  @ requires \separated(source + (0 .. length - 1), target + (0 .. length));
  @ requires Sorted(source, length);
  @ assigns target[0 .. length];
  @ ensures Sorted(target, length + 1);
  @ ensures \exists integer p; 0 <= p <= length &&
  @   target[p] == key &&
  @   (\forall integer i; 0 <= i < p ==> target[i] == source[i]) &&
  @   (\forall integer i; p <= i < length ==> target[i + 1] == source[i]);
  @*/
static inline void insert_sorted(const int *source, int length, int key, int *target) {
  int pos = 0;

  /*@ loop invariant 0 <= pos <= length;
    @ loop invariant \forall integer i; 0 <= i < pos ==> source[i] < key;
    @ loop assigns pos;
    @ loop variant length - pos;
    @*/
  while (pos < length && source[pos] < key) {
    pos++;
  }

  /*@ loop invariant 0 <= i <= pos;
    @ loop invariant \forall integer j; 0 <= j < i ==> target[j] == source[j];
    @ loop assigns i, target[0 .. pos - 1];
    @ loop variant pos - i;
    @*/
  for (int i = 0; i < pos; i++) {
    target[i] = source[i];
  }

  target[pos] = key;

  /*@ loop invariant pos <= i <= length;
    @ loop invariant \forall integer j; 0 <= j < pos ==> target[j] == source[j];
    @ loop invariant target[pos] == key;
    @ loop invariant \forall integer j; pos <= j < i ==> target[j + 1] == source[j];
    @ loop assigns i, target[pos + 1 .. length];
    @ loop variant length - i;
    @*/
  for (int i = pos; i < length; i++) {
    target[i + 1] = source[i];
  }
}

#endif
