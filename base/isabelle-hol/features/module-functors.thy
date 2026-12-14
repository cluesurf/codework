theory ModuleFunctors
  imports Main
begin

locale step_spec =
  fixes delta :: int

locale make_counter = step_spec
begin

definition increment :: "int \<Rightarrow> int" where
  "increment x = x + delta"

end

interpretation counter_by_five: make_counter 5 .

lemma counter_by_five_check:
  "counter_by_five.increment 10 = 15"
  by (simp add: counter_by_five.increment_def)

value "counter_by_five.increment 10"

end
