// Ordered insertion specification preserving sortedness and membership (02-sorted-insert)

spec "sorted-insert" {
  version "0.1.0"
}

use "@specforge/software"
use "@specforge/governance"
use "@specforge/formal"

type int_value "Signed 64-bit integer element" {
  status verified
}

type int_sequence "Finite ordered sequence of integer elements" {
  status verified
}

behavior is_sorted "Check whether a sequence is non-decreasing" {
  status   verified
  contract "Returns true iff forall i, j. 0 <= i < j < len(xs) => xs[i] <= xs[j]"
  types    [int_sequence]

  verify unit "empty and singleton sequences are sorted"
  verify unit "detects adjacent inversion"
}

behavior insert_sorted "Insert an integer into a sorted sequence while preserving order" {
  status   verified
  contract "Requires is_sorted(xs); returns ys such that is_sorted(ys) and multiset(ys) == multiset(xs) + {x}"
  types    [int_value, int_sequence]

  verify unit "inserts into empty sequence"
  verify unit "inserts before minimum element"
  verify unit "inserts into interior preserving non-decreasing order"
  verify unit "inserts after maximum element"
}

invariant insert_preserves_sortedness "Ordered insertion never violates non-decreasing order" {
  status   verified
  enforced [insert_sorted, is_sorted]
  rule     "forall x: int_value, xs: int_sequence. is_sorted(xs) => is_sorted(insert_sorted(x, xs))"

  verify formal "structural induction over xs"
}

invariant insert_preserves_membership "Output elements are exactly the input elements plus the inserted element" {
  status   verified
  enforced [insert_sorted]
  rule     "forall x, y: int_value, xs: int_sequence. member(y, insert_sorted(x, xs)) <=> (y == x || member(y, xs))"

  verify formal "structural induction over xs"
}
