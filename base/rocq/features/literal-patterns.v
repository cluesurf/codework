From Coq Require Import String.
Open Scope string_scope.

Definition http_label (code : nat) : string :=
  match code with
  | 200 => "ok"
  | 404 => "not_found"
  | 500 => "server_error"
  | _ => "other"
  end.

Example code_200 : http_label 200 = "ok" := eq_refl.
Example code_404 : http_label 404 = "not_found" := eq_refl.
Example code_418 : http_label 418 = "other" := eq_refl.
