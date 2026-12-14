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
  fixes s :: protocol_state
  assumes "safety_invariant s"
  shows "mutual_exclusion s"
proof (unfold mutual_exclusion_def, rule notI)
  assume both: "process_one s = Critical \<and> process_two s = Critical"
  from assms both have "lock_owner s = First" and "lock_owner s = Second"
    unfolding safety_invariant_def by auto
  hence "First = Second" by simp
  thus False by simp
qed

lemma initial_invariant:
  shows "safety_invariant initial_state"
proof -
  show ?thesis unfolding safety_invariant_def initial_state_def by simp
qed

lemma step_preserves_invariant:
  fixes s s' :: protocol_state
  assumes "step s s'" and "safety_invariant s"
  shows "safety_invariant s'"
using assms
proof (induction rule: step.induct)
  case (request_one p2 owner)
  thus ?case unfolding safety_invariant_def by simp
next
  case (enter_one p2)
  from enter_one have "p2 \<noteq> Critical" unfolding safety_invariant_def by auto
  thus ?case unfolding safety_invariant_def by simp
next
  case (leave_one p2)
  from leave_one have "p2 \<noteq> Critical" unfolding safety_invariant_def by auto
  thus ?case unfolding safety_invariant_def by simp
next
  case (request_two p1 owner)
  thus ?case unfolding safety_invariant_def by simp
next
  case (enter_two p1)
  from enter_two have "p1 \<noteq> Critical" unfolding safety_invariant_def by auto
  thus ?case unfolding safety_invariant_def by simp
next
  case (leave_two p1)
  from leave_two have "p1 \<noteq> Critical" unfolding safety_invariant_def by auto
  thus ?case unfolding safety_invariant_def by simp
qed

theorem reachable_invariant:
  fixes s :: protocol_state
  assumes "step\<^sup>*\<^sup>* initial_state s"
  shows "safety_invariant s"
using assms
proof (induction rule: rtranclp_induct)
  case base
  show ?case by (rule initial_invariant)
next
  case (step y z)
  show ?case by (rule step_preserves_invariant[OF step.hyps(2) step.IH])
qed

theorem reachable_mutual_exclusion:
  fixes s :: protocol_state
  assumes "step\<^sup>*\<^sup>* initial_state s"
  shows "mutual_exclusion s"
proof -
  have "safety_invariant s" by (rule reachable_invariant[OF assms])
  thus ?thesis by (rule invariant_implies_mutex)
qed

end
