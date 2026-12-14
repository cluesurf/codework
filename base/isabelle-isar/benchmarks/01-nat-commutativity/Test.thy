theory Test
  imports Code
begin

definition two :: unary where
  "two = Succ (Succ Zero)"

definition three :: unary where
  "three = Succ (Succ (Succ Zero))"

lemma verify_identity:
  shows "add_unary three Zero = three"
proof -
  show ?thesis by (rule add_zero_right)
qed

lemma verify_commutativity:
  shows "add_unary two three = add_unary three two"
proof -
  show ?thesis by (rule add_commutativity)
qed

thm add_zero_left add_zero_right add_commutativity

end
