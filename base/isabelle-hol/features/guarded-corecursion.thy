theory GuardedCorecursion
  imports Main
begin

codatatype 'a stream = SCons (shd: 'a) (stl: "'a stream")

primcorec ones :: "nat stream" where
  "ones = SCons 1 ones"

fun stake :: "nat \<Rightarrow> 'a stream \<Rightarrow> 'a list" where
  "stake 0 _ = []"
| "stake (Suc n) s = shd s # stake n (stl s)"

(* Unguarded definitions such as `primcorec bad where "bad = stl bad"` are
   rejected because the corecursive call is not guarded by SCons. *)
lemma ones_prefix:
  "stake 3 ones = [1, 1, 1]"
  by (simp add: eval_nat_numeral)

end
