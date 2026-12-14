theory Shadowing
  imports Main
begin

definition parseInt42 :: "string \<Rightarrow> int" where
  "parseInt42 s = (if s = ''42'' then 42 else 0)"

definition shadowedResult :: int where
  "shadowedResult =
    (let value = ''42'' in
     let value = parseInt42 value in
     let value = value * 2 in
     value)"

lemma "shadowedResult = 84"
  by (simp add: shadowedResult_def parseInt42_def)

end
