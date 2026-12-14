theory Code
  imports Main
begin

datatype process_phase = Idle | Waiting | Critical
datatype lock_owner = Nobody | First | Second

record protocol_state =
  process_one :: process_phase
  process_two :: process_phase
  lock_owner  :: lock_owner

definition initial_state :: protocol_state where
  "initial_state = \<lparr> process_one = Idle, process_two = Idle, lock_owner = Nobody \<rparr>"

definition safety_invariant :: "protocol_state \<Rightarrow> bool" where
  "safety_invariant s \<longleftrightarrow>
    (process_one s = Critical \<longrightarrow> lock_owner s = First) \<and>
    (process_two s = Critical \<longrightarrow> lock_owner s = Second)"

definition mutual_exclusion :: "protocol_state \<Rightarrow> bool" where
  "mutual_exclusion s \<longleftrightarrow> \<not> (process_one s = Critical \<and> process_two s = Critical)"

inductive step :: "protocol_state \<Rightarrow> protocol_state \<Rightarrow> bool" where
  request_one:
    "step \<lparr> process_one = Idle, process_two = p2, lock_owner = owner \<rparr>
          \<lparr> process_one = Waiting, process_two = p2, lock_owner = owner \<rparr>"
| enter_one:
    "step \<lparr> process_one = Waiting, process_two = p2, lock_owner = Nobody \<rparr>
          \<lparr> process_one = Critical, process_two = p2, lock_owner = First \<rparr>"
| leave_one:
    "step \<lparr> process_one = Critical, process_two = p2, lock_owner = First \<rparr>
          \<lparr> process_one = Idle, process_two = p2, lock_owner = Nobody \<rparr>"
| request_two:
    "step \<lparr> process_one = p1, process_two = Idle, lock_owner = owner \<rparr>
          \<lparr> process_one = p1, process_two = Waiting, lock_owner = owner \<rparr>"
| enter_two:
    "step \<lparr> process_one = p1, process_two = Waiting, lock_owner = Nobody \<rparr>
          \<lparr> process_one = p1, process_two = Critical, lock_owner = Second \<rparr>"
| leave_two:
    "step \<lparr> process_one = p1, process_two = Critical, lock_owner = Second \<rparr>
          \<lparr> process_one = p1, process_two = Idle, lock_owner = Nobody \<rparr>"

lemma invariant_implies_mutex:
  "safety_invariant s \<Longrightarrow> mutual_exclusion s"
  by (auto simp add: safety_invariant_def mutual_exclusion_def)

lemma initial_invariant:
  "safety_invariant initial_state"
  by (simp add: safety_invariant_def initial_state_def)

lemma step_preserves_invariant:
  "step s s' \<Longrightarrow> safety_invariant s \<Longrightarrow> safety_invariant s'"
  by (induction rule: step.induct) (auto simp add: safety_invariant_def)

theorem reachable_invariant:
  "step\<^sup>*\<^sup>* initial_state s \<Longrightarrow> safety_invariant s"
  by (induction rule: rtranclp_induct) (auto simp add: initial_invariant step_preserves_invariant)

theorem reachable_mutual_exclusion:
  "step\<^sup>*\<^sup>* initial_state s \<Longrightarrow> mutual_exclusion s"
  by (rule invariant_implies_mutex[OF reachable_invariant])

end
