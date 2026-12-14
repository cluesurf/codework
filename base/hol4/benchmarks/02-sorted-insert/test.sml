use "code.sml";

val sample_sorted = prove (
  `is_sorted [1; 4; 7]`,
  rw [is_sorted_def]
);

val verify_insert_sorted = prove (
  `is_sorted (insert_sorted 5 [1; 4; 7])`,
  metis_tac [insert_preserves_sorted, sample_sorted]
);

val verify_insert_value = prove (
  `insert_sorted 5 [1; 4; 7] = [1; 4; 5; 7]`,
  EVAL_TAC
);

val verify_insert_member = prove (
  `MEM 5 (insert_sorted 5 [1; 4; 7])`,
  rw [insert_membership]
);

val _ = (
  print (thm_to_string insert_preserves_sorted ^ "\n");
  print (thm_to_string insert_membership ^ "\n");
  print (thm_to_string verify_insert_value ^ "\n")
);
