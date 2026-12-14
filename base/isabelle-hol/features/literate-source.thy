theory LiterateSource
  imports Main
begin

section \<open>Literate Greeting\<close>

text \<open>
  Isabelle theory files are natively literate: prose sections inside
  cartouches typeset into documentation while the kernel checks the
  formal definitions and lemmas directly.
\<close>

definition greet :: "string \<Rightarrow> string" where
  "greet name = ''Hello, '' @ name @ ''!''"

text \<open>
  Applying @{const greet} to @{term "''Ada''"} yields @{term "''Hello, Ada!''"}.
\<close>

lemma greet_ada:
  "greet ''Ada'' = ''Hello, Ada!''"
  by (simp add: greet_def)

value "greet ''Ada''"

end
