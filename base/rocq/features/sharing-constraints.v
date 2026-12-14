From Coq Require Import String.
Open Scope string_scope.

Module Type NODE.
  Parameter id : Type.
  Parameter lookup : id -> string.
End NODE.

Module Type EDGE.
  Parameter t : Type.
  Parameter node_id : Type.
  Parameter source : t -> node_id.
End EDGE.

Module GraphOps (N : NODE) (E : EDGE with Definition node_id := N.id).
  Definition source_label (e : E.t) : string := N.lookup (E.source e).
End GraphOps.

Module NatNode <: NODE.
  Definition id := nat.
  Definition lookup (n : nat) := if Nat.eqb n 1 then "start" else "node".
End NatNode.

Module NatEdge <: EDGE.
  Definition t := (nat * nat)%type.
  Definition node_id := nat.
  Definition source (e : t) := fst e.
End NatEdge.

Module Ops := GraphOps NatNode NatEdge.
Example edge_src : Ops.source_label (1, 2) = "start" := eq_refl.
