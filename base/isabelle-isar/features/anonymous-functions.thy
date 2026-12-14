theory AnonymousFunctions
  imports Main
begin

definition makeAdder :: "int \<Rightarrow> (int \<Rightarrow> int)" where
  "makeAdder step = (\<lambda>x. x + step)"

definition addFive :: "int \<Rightarrow> int" where
  "addFive = makeAdder 5"

lemma "addFive 7 = 12"
  by (simp add: addFive_def makeAdder_def)

end
