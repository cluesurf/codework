theory RepeatedReplacement
  imports Main
begin

lemma add_zero_r:
  "(x :: nat) + 0 = x"
  by simp

lemma add_zero_l:
  "0 + (x :: nat) = x"
  by simp

(* `simp only:` exhaustively reapplies the rewrite rules to a fixed point. *)
lemma simplify_nested:
  "((a + 0) + (0 + b)) + 0 = (a + b :: nat)"
  by (simp only: add_zero_r add_zero_l)

lemma simplify_chain:
  "0 + (0 + c) = (c :: nat)"
  by (simp only: add_zero_r add_zero_l)

end
