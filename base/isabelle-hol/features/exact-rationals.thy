theory ExactRationals
  imports Main HOL.Rat
begin

definition rational_sum :: rat where
  "rational_sum = 1 / 3 + 1 / 6"

definition rational_product :: rat where
  "rational_product = (2 / 3) * (9 / 4)"

lemma rational_arithmetic:
  "rational_sum = 1 / 2 \<and> rational_product = 3 / 2"
  by (simp add: rational_sum_def rational_product_def)

value "rational_sum"
value "rational_product"

end
