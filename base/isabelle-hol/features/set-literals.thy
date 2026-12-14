theory SetLiterals
  imports Main
begin

definition tags :: "string set" where
  "tags = {''red'', ''blue'', ''red'', ''green''}"

definition unique_tag_count :: nat where
  "unique_tag_count = card tags"

lemma unique_tag_count_three:
  "unique_tag_count = 3"
  by (simp add: unique_tag_count_def tags_def)

value "unique_tag_count"

end
