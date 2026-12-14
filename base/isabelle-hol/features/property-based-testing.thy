theory PropertyBasedTesting
  imports Main
begin

(* Isabelle's built-in Quickcheck runs random trials and shrinks failing inputs. *)
lemma rev_involutive:
  fixes xs :: "int list"
  shows "rev (rev xs) = xs"
  quickcheck [random, iterations = 100, expect = no_counterexample]
  by simp

end
