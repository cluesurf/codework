From Coq Require Import String.
Open Scope string_scope.

Definition ready_tag : string := "ready".

(* Subset type inhabited only by strings provably equal to `ready_tag`. *)
Definition ReadyTag : Type := { s : string | s = ready_tag }.

Definition ready_value : ReadyTag := exist _ ready_tag eq_refl.

Definition accept_only_ready (tag : ReadyTag) : bool := true.

Example accept_ready : accept_only_ready ready_value = true := eq_refl.

Fail Definition reject_pending : ReadyTag := exist _ "pending" eq_refl.
