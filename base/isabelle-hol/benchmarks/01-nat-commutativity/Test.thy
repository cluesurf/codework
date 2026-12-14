theory Test
  imports Code
begin

definition two :: unary where
  "two = Succ (Succ Zero)"

definition three :: unary where
  "three = Succ (Succ (Succ Zero))"

lemma verify_identity:
  "add_unary three Zero = three"
  by (rule add_zero_right)

lemma verify_commutativity:
  "add_unary two three = add_unary three two"
  by (rule add_commutativity)

thm add_zero_left add_zero_right add_commutativity
value "add_unary two three"

end
