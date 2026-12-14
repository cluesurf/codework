Notation "'unless' cond 'then' updated 'keep' current" :=
  (if negb cond then updated else current)
  (at level 200).

Definition after_first : nat := unless false then 99 keep 0.
Definition after_second : nat := unless true then 0 keep after_first.

Example unless_results :
  after_first = 99 /\ after_second = 99 := conj eq_refl eq_refl.
