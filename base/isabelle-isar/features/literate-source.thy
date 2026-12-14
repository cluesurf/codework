theory LiterateGreeting
  imports Main
begin

section \<open>Greeting Formatter\<close>

text \<open>
  This literate theory mixes prose explanation with executable definitions.
  The function @{const greet} formats a greeting for a given name.
\<close>

definition greet :: "string \<Rightarrow> string" where
  "greet name = ''Hello, '' @ name @ ''!''"

value "greet ''Ada''"

end
