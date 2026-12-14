theory Threads
  imports Main
begin

(* Isabelle/ML spawns native Poly/ML OS threads with Future.fork and Future.join. *)
ML \<open>
  fun sum_ints xs = fold (fn x => fn acc => x + acc) xs 0

  fun threaded_sum (left, right) =
    let
      val t1 = Future.fork (fn () => sum_ints left)
      val t2 = Future.fork (fn () => sum_ints right)
    in
      Future.join t1 + Future.join t2
    end

  val combined_total = threaded_sum ([1, 2, 3], [4, 5, 6])
\<close>

lemma partial_sums_total:
  "sum_list [1, 2, 3 :: int] + sum_list [4, 5, 6] = 21"
  by simp

end
