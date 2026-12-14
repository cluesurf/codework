theory Shadowing
  imports Main
begin

definition parse_nat :: "string \<Rightarrow> int" where
  "parse_nat s =
    foldl (\<lambda>acc c. acc * 10 + int ((of_char c :: nat) - of_char (CHR ''0''))) 0 s"

definition shadowed_result :: int where
  "shadowed_result =
    (let val = ''42'' in
     let val = parse_nat val in
     let val = val * 2 in
     val)"

lemma shadowed_is_84:
  "shadowed_result = 84"
  by eval

value "shadowed_result"

end
