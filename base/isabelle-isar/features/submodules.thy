theory Submodules
  imports Main
begin

locale math begin
  definition square :: "int \<Rightarrow> int" where
    "square x = x * x"
end

experiment
begin
  lemma test_square: "math.square 5 = 25"
    by (simp add: math.square_def)
end

end
