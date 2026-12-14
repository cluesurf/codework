theory Code
  imports Main
begin

datatype unary = Zero | Succ unary

fun add_unary :: "unary \<Rightarrow> unary \<Rightarrow> unary" where
  "add_unary Zero b = b"
| "add_unary (Succ a) b = Succ (add_unary a b)"

lemma add_zero_left:
  fixes a :: unary
  shows "add_unary Zero a = a"
proof -
  show ?thesis by simp
qed

lemma add_zero_right:
  fixes a :: unary
  shows "add_unary a Zero = a"
proof (induction a)
  case Zero
  show ?case by simp
next
  case (Succ a)
  have "add_unary (Succ a) Zero = Succ (add_unary a Zero)" by simp
  also have "... = Succ a" using Succ.IH by simp
  finally show ?case .
qed

lemma add_succ_right:
  fixes a b :: unary
  shows "add_unary a (Succ b) = Succ (add_unary a b)"
proof (induction a)
  case Zero
  show ?case by simp
next
  case (Succ a)
  have "add_unary (Succ a) (Succ b) = Succ (add_unary a (Succ b))" by simp
  also have "... = Succ (Succ (add_unary a b))" using Succ.IH by simp
  also have "... = Succ (add_unary (Succ a) b)" by simp
  finally show ?case .
qed

theorem add_commutativity:
  fixes a b :: unary
  shows "add_unary a b = add_unary b a"
proof (induction a)
  case Zero
  have "add_unary Zero b = b" by (rule add_zero_left)
  also have "... = add_unary b Zero" by (rule add_zero_right[symmetric])
  finally show ?case .
next
  case (Succ a)
  have "add_unary (Succ a) b = Succ (add_unary a b)" by simp
  also have "... = Succ (add_unary b a)" using Succ.IH by simp
  also have "... = add_unary b (Succ a)" by (rule add_succ_right[symmetric])
  finally show ?case .
qed

end
