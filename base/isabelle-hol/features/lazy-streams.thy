theory LazyStreams
  imports Main "HOL-Library.Stream"
begin

definition naturals :: "nat stream" where
  "naturals = siterate Suc 1"

primcorec filter_even_step :: "nat stream \<Rightarrow> nat stream" where
  "shd (filter_even_step s) = (if even (shd s) then shd s else shd (stl s))"
| "stl (filter_even_step s) = filter_even_step (stl (stl s))"

definition first_even_naturals :: "nat \<Rightarrow> nat list" where
  "first_even_naturals n = stake n (filter_even_step naturals)"

lemma first_four_evens:
  "first_even_naturals 4 = [2, 4, 6, 8]"
  by (simp add: first_even_naturals_def naturals_def eval_nat_numeral)

end
