From Coq Require Import String Extraction.
Open Scope string_scope.

(* Rocq's OCaml runtime and extracted code use a tracing garbage collector
   that preserves reachable chains while reclaiming unreachable cyclic graphs. *)
Inductive Chain : Type :=
| EndNode : string -> Chain
| Link : string -> Chain -> Chain.

CoInductive Cycle : Type :=
| CycleStep : string -> Cycle -> Cycle.

CoFixpoint orphan_a : Cycle := CycleStep "orphanA" orphan_b
with orphan_b : Cycle := CycleStep "orphanB" orphan_a.

Definition reachable_tail : string :=
  let head := Link "head" (Link "middle" (EndNode "tail")) in
  let _dropped := orphan_a in
  match head with
  | Link _ (Link _ (EndNode v)) => v
  | _ => ""
  end.

Example chain_survives : reachable_tail = "tail" := eq_refl.
