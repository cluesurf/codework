theory Quasiquotation
  imports Main
begin

(* Isabelle/ML term antiquotations splice evaluated ML values into quoted HOL terms. *)
ML \<open>
  val scale = 3
  val scale_term = HOLogic.mk_number \<^typ>\<open>int\<close> scale
  val x_var = Free ("x", \<^typ>\<open>int\<close>)
  val scaled_expr = \<^term>\<open>(*) :: int \<Rightarrow> int \<Rightarrow> int\<close> $ scale_term $ x_var
  val at_five = Term.subst_free [(x_var, \<^term>\<open>5 :: int\<close>)] scaled_expr
  val result_thm = Simplifier.rewrite \<^context> (Thm.cterm_of \<^context> at_five)
\<close>

definition scale_by_three :: "int \<Rightarrow> int" where
  "scale_by_three x = 3 * x"

lemma scale_at_five:
  "scale_by_three 5 = 15"
  by (simp add: scale_by_three_def)

end
