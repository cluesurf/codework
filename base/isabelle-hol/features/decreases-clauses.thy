theory DecreasesClauses
  imports Main
begin

function ack :: "nat \<Rightarrow> nat \<Rightarrow> nat" where
  "ack 0 n = Suc n"
| "ack (Suc m) 0 = ack m (Suc 0)"
| "ack (Suc m) (Suc n) = ack m (ack (Suc m) n)"
  by pat_completeness auto

termination
  by (relation "less_than <*lex*> less_than") auto

lemma ack_two_three:
  "ack 2 3 = 9"
  by eval

value "ack 2 3"

end
