theory TypeInference
  imports Main
begin

definition doubledSum where
  "doubledSum =
    (let xs = [1, 2, 3 :: int];
         doubled = map (\<lambda>x. x * 2) xs
     in sum_list doubled)"

lemma "doubledSum = 12"
  by (simp add: doubledSum_def)

end
