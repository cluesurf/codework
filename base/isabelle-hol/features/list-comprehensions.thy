theory ListComprehensions
  imports Main
begin

definition even_squares :: "int list" where
  "even_squares = [x * x. x \<leftarrow> [1..10], even x]"

lemma even_squares_check:
  "even_squares = [4, 16, 36, 64, 100]"
  by eval

value "even_squares"

end
