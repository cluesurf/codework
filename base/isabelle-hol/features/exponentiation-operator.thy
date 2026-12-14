theory ExponentiationOperator
  imports Main
begin

(* `^` is right-associative (infixr 80) in HOL.Power. *)
lemma right_associative_power:
  "(2 :: int) ^ 3 ^ 2 = 512"
  by simp

lemma power_basic:
  "(3 :: int) ^ 4 = 81"
  by simp

(* Parentheses distinguish negating a power from squaring a negative base. *)
lemma negation_and_power:
  "- ((2 :: int) ^ 2) = -4 \<and> (-2 :: int) ^ 2 = 4"
  by simp

end
