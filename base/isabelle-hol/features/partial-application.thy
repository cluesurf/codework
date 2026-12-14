theory PartialApplication
  imports Main
begin

definition format_tag :: "string \<Rightarrow> string \<Rightarrow> string" where
  "format_tag prefix msg = prefix @ msg"

definition info_log :: "string \<Rightarrow> string" where
  "info_log = format_tag ''[info] ''"

lemma info_log_ready:
  "info_log ''ready'' = ''[info] ready''"
  by (simp add: info_log_def format_tag_def)

value "info_log ''ready''"

end
