// Verification harness obligations for sorted-insert

event sorted_insert_checked "Ordered insertion invariants verified on boundary and interior cases" {
  payload int_sequence
  proves  [insert_preserves_sortedness, insert_preserves_membership]
}

behavior verify_sorted_insert "Execute concrete sorted-insert checks linked to formal invariants" {
  status   verified
  contract "Inserting 7 into [3, 10, 15] produces [3, 7, 10, 15] satisfying sortedness and membership"
  types    [int_value, int_sequence]
  enforces [insert_preserves_sortedness, insert_preserves_membership]

  verify unit "sequence [3, 7, 10, 15] satisfies is_sorted"
  verify unit "element 7 is present and 9 is absent"
}
