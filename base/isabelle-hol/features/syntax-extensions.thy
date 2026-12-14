theory SyntaxExtensions
  imports Main
begin

syntax
  "_repeat_times" :: "nat \<Rightarrow> ('a \<Rightarrow> 'a) \<Rightarrow> 'a \<Rightarrow> 'a"
    ("repeat _ times do _ from _" [60, 60, 60] 60)

translations
  "repeat n times do f from x" \<rightleftharpoons> "(f ^^ n) x"

lemma repeat_three_times:
  "(repeat 3 times do (\<lambda>total. total + (1 :: int)) from 0) = 3"
  by (simp add: eval_nat_numeral)

lemma repeat_zero_times:
  "(repeat 0 times do (\<lambda>total. total + (1 :: int)) from 0) = 0"
  by simp

end
