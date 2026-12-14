theory Test
  imports Code
begin

definition final_state :: protocol_state where
  "final_state = \<lparr> process_one = Idle, process_two = Critical, lock_owner = Second \<rparr>"

lemma verify_trace_mutex:
  shows "mutual_exclusion final_state"
proof -
  let ?s1 = "\<lparr> process_one = Waiting, process_two = Idle, lock_owner = Nobody \<rparr>"
  let ?s2 = "\<lparr> process_one = Critical, process_two = Idle, lock_owner = First \<rparr>"
  let ?s3 = "\<lparr> process_one = Idle, process_two = Idle, lock_owner = Nobody \<rparr>"
  let ?s4 = "\<lparr> process_one = Idle, process_two = Waiting, lock_owner = Nobody \<rparr>"
  have r0: "step\<^sup>*\<^sup>* initial_state initial_state" by simp
  have r1: "step\<^sup>*\<^sup>* initial_state ?s1"
    using r0 step.request_one[of Idle Nobody] unfolding initial_state_def by auto
  have r2: "step\<^sup>*\<^sup>* initial_state ?s2"
    using r1 step.enter_one[of Idle] by (rule rtranclp.rtrancl_into_rtrancl)
  have r3: "step\<^sup>*\<^sup>* initial_state ?s3"
    using r2 step.leave_one[of Idle] by (rule rtranclp.rtrancl_into_rtrancl)
  have r4: "step\<^sup>*\<^sup>* initial_state ?s4"
    using r3 step.request_two[of Idle Nobody] by (rule rtranclp.rtrancl_into_rtrancl)
  have r5: "step\<^sup>*\<^sup>* initial_state final_state"
    using r4 step.enter_two[of Idle] unfolding final_state_def by (rule rtranclp.rtrancl_into_rtrancl)
  show ?thesis by (rule reachable_mutual_exclusion[OF r5])
qed

thm initial_invariant step_preserves_invariant reachable_mutual_exclusion

end
