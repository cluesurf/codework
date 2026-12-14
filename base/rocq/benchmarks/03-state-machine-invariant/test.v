From Bench Require Import code.

Definition state_one : State := mkState Waiting Idle Nobody.
Definition state_two : State := mkState Critical Idle First.
Definition state_three : State := mkState Critical Waiting First.
Definition state_four : State := mkState Idle Waiting Nobody.
Definition state_five : State := mkState Idle Critical Second.

Lemma trace_reachable : Reachable state_five.
Proof.
  apply (reachStep state_four state_five).
  - apply (reachStep state_three state_four).
    + apply (reachStep state_two state_three).
      * apply (reachStep state_one state_two).
        -- apply (reachStep initialState state_one).
           ++ exact reachInit.
           ++ apply requestOne.
        -- apply enterOne.
      * apply requestTwo.
    + apply leaveOne.
  - apply enterTwo.
Qed.

Example verify_trace_mutex : mutualExclusion state_five :=
  reachable_mutual_exclusion state_five trace_reachable.

Check initial_invariant.
Check step_preserves_invariant.
Check reachable_mutual_exclusion.
Print Assumptions reachable_mutual_exclusion.
