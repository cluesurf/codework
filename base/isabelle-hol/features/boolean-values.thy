theory BooleanValues
  imports Main
begin

definition is_ready :: bool where
  "is_ready = True"

definition has_error :: bool where
  "has_error = False"

(* Integers such as `1` cannot be substituted where `bool` is required. *)
lemma boolean_logic:
  "(is_ready \<and> \<not> has_error) = True \<and>
   (\<not> is_ready \<or> has_error) = False \<and>
   (False \<or> (3 :: int) > 5) = False"
  by (simp add: is_ready_def has_error_def)

value "is_ready \<and> \<not> has_error"

end
