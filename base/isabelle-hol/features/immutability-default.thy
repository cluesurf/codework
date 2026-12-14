theory ImmutabilityDefault
  imports Main
begin

definition base_val :: int where
  "base_val = 10"

definition next_val :: int where
  "next_val = base_val + 5"

(* HOL bindings are immutable by default; Isabelle/ML provides explicit refs. *)
ML \<open>
  val count = Unsynchronized.ref 0
  val _ = count := !count + 1
  val _ = count := !count + 1
  val final_count = !count
\<close>

lemma immutable_values:
  "base_val = 10 \<and> next_val = 15"
  by (simp add: base_val_def next_val_def)

end
