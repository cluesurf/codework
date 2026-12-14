theory BuiltInDocGen
  imports Complex_Main
begin

text \<open>
  Computes the price including tax.
  Build browsable documentation with: @{verbatim \<open>isabelle build -o document=pdf -D .\<close>}.
\<close>
definition addTax :: "real \<Rightarrow> real \<Rightarrow> real" where
  "addTax price rate = price * (1 + rate)"

end
