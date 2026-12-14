theory CallByValue
  imports Main
begin

definition add_ten_locally :: "int \<Rightarrow> int" where
  "add_ten_locally amount = (let amount = amount + 10 in amount)"

definition check_caller :: "int \<Rightarrow> int \<times> int" where
  "check_caller price = (add_ten_locally price, price)"

lemma caller_unchanged:
  "check_caller 50 = (60, 50) \<and> check_caller 0 = (10, 0)"
  by (simp add: check_caller_def add_ten_locally_def)

value "check_caller 50"

end
