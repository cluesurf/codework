From Coq Require Import Extraction.

(* Propositions in `Prop` carry static evidence and erase to zero runtime bytes. *)
Inductive Verified : Prop :=
| IsVerified : Verified.

Record Token := MkToken {
  token_id : nat;
  token_proof : Verified
}.

Definition verify_token (t : Token) : nat :=
  token_id t.

Example verified_token_id :
  verify_token (MkToken 7 IsVerified) = 7 := eq_refl.

(* Extracted OCaml representation strips `Verified` completely. *)
Extraction Token.
