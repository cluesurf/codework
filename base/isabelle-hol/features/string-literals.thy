theory StringLiterals
  imports Main
begin

definition greeting :: string where
  \<open>greeting = ''Hello, "world"'' @ [CHR 0x0A]\<close>

lemma greeting_length:
  "length greeting = 15"
  by (simp add: greeting_def)

lemma greeting_ends_with_newline:
  "last greeting = CHR 0x0A"
  by (simp add: greeting_def)

value "length greeting"

end
