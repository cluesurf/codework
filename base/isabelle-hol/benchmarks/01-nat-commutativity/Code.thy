theory Code
  imports Main
begin

datatype unary = Zero | Succ unary

fun add_unary :: "unary \<Rightarrow> unary \<Rightarrow> unary" where
  "add_unary Zero b = b"
| "add_unary (Succ a) b = Succ (add_unary a b)"

lemma add_zero_left [simp]:
  "add_unary Zero a = a"
  by simp

lemma add_zero_right [simp]:
  "add_unary a Zero = a"
  by (induction a) auto

lemma add_succ_right [simp]:
  "add_unary a (Succ b) = Succ (add_unary a b)"
  by (induction a) auto

theorem add_commutativity:
  "add_unary a b = add_unary b a"
  by (induction a) auto

end
