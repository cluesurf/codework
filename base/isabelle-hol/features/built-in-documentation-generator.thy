theory BuiltInDocumentationGenerator
  imports Complex_Main
begin

section \<open>Tax Calculation\<close>

definition add_tax :: "real \<Rightarrow> real \<Rightarrow> real" where
  "add_tax price rate = price * (1 + rate)"

text \<open>
  Computes the tax-inclusive price via @{const add_tax}.
  Parameters: @{term price} and @{term rate} of type @{typ real}.
  Generate HTML and PDF docs with: @{verbatim "isabelle build -o browser_info -o document=pdf -D ."}
\<close>

lemma add_tax_example:
  "add_tax 100 (1 / 10) = 110"
  by (simp add: add_tax_def)

end
