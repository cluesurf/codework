From Coq Require Import String.
Open Scope string_scope.

Record Profile := MkProfile {
  name : string;
  role : string;
  active : bool
}.

(* Immutable field setter (automated at scale by the `coq-record-update` library). *)
Definition set_role (new_role : string) (p : Profile) : Profile :=
  {| name := name p; role := new_role; active := active p |}.

Definition original : Profile :=
  {| name := "Ada"; role := "member"; active := true |}.

Definition promoted : Profile :=
  set_role "admin" original.

Example updated_profile :
  promoted = {| name := "Ada"; role := "admin"; active := true |} := eq_refl.
Example original_unchanged :
  role original = "member" := eq_refl.
