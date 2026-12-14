theory AnonymousFunctions
  imports Main
begin

definition make_adder :: "int \<Rightarrow> (int \<Rightarrow> int)" where
  "make_adder step = (\<lambda>x. x + step)"

definition add_five :: "int \<Rightarrow> int" where
  "add_five = make_adder 5"

lemma anonymous_closures:
  "add_five 7 = 12 \<and> make_adder 10 3 = 13"
  by (simp add: add_five_def make_adder_def)

value "add_five 7"

end
