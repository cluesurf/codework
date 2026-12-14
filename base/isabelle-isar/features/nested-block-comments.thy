theory NestedComments
  imports Main
begin

definition activeValue :: int where
  "activeValue =
    (* outer comment disabling old code
       (* inner comment around legacy formula: 10 + 20 *)
       still commented out *)
    42"

lemma "activeValue = 42"
  by (simp add: activeValue_def)

end
