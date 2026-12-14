theory StaticTyping
  imports Main
begin

definition line_total :: "int \<Rightarrow> int \<Rightarrow> int" where
  "line_total unit_price quantity = unit_price * quantity"

(* Passing a mismatched argument such as `line_total ''15'' 3` is rejected statically. *)
lemma line_total_check:
  "line_total 15 3 = 45"
  by (simp add: line_total_def)

value "line_total 15 3"

end
