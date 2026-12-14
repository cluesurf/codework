theory TracingCollection
  imports Main
begin

datatype chain = End string | Link string chain

fun tail_value :: "chain \<Rightarrow> string" where
  "tail_value (End v) = v"
| "tail_value (Link _ rest) = tail_value rest"

definition reachable_chain :: chain where
  "reachable_chain = Link ''head'' (Link ''middle'' (End ''tail''))"

(* Isabelle runs on Poly/ML's generational tracing garbage collector,
   reclaiming unreachable cyclic graphs while preserving live chains. *)
ML \<open>
  datatype node = Node of string * node option Unsynchronized.ref
  fun make_orphan_cycle () =
    let
      val a = Node ("orphanA", Unsynchronized.ref NONE)
      val b = Node ("orphanB", Unsynchronized.ref (SOME a))
      val Node (_, ra) = a
    in ra := SOME b end
  val _ = make_orphan_cycle ()
  val _ = PolyML.fullGC ()
\<close>

lemma chain_survives:
  "tail_value reachable_chain = ''tail''"
  by (simp add: reachable_chain_def)

end
