theory Test
  imports Code
begin

definition final_state :: protocol_state where
  "final_state = \<lparr> process_one = Idle, process_two = Critical, lock_owner = Second \<rparr>"

lemma trace_reachable:
  "step\<^sup>*\<^sup>* initial_state final_state"
proof -
  let ?s1 = "\<lparr> process_one = Waiting, process_two = Idle, lock_owner = Nobody \<rparr>"
  let ?s2 = "\<lparr> process_one = Critical, process_two = Idle, lock_owner = First \<rparr>"
  let ?s3 = "\<lparr> process_one = Idle, process_two = Idle, lock_owner = Nobody \<rparr>"
  let ?s4 = "\<lparr> process_one = Idle, process_two = Waiting, lock_owner = Nobody \<rparr>"
  have "step initial_state ?s1" by (simp add: initial_state_def step.request_one)
  moreover have "step ?s1 ?s2" by (rule step.enter_one)
  moreover have "step ?s2 ?s3" by (rule step.leave_one)
  moreover have "step ?s3 ?s4" by (rule step.request_two)
  moreover have "step ?s4 final_state" by (simp add: final_state_def step.enter_two)
  ultimately show ?thesis
    by (meson rtranclp.rtrancl_into_rtrancl rtranclp.rtrancl_refl)
qed

lemma verify_trace_mutex:
  "mutual_exclusion final_state"
  by (rule reachable_mutual_exclusion[OF trace_reachable])

thm initial_invariant step_preserves_invariant reachable_mutual_exclusion

end
