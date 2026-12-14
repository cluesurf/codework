theory TypeInference
  imports Main
begin

definition doubled_sum where
  "doubled_sum =
    (let nums = [1, 2, 3 :: int];
         doubled = map (\<lambda>n. n * 2) nums
     in sum_list doubled)"

lemma doubled_sum_check:
  "doubled_sum = 12"
  by (simp add: doubled_sum_def)

value "doubled_sum"

end
