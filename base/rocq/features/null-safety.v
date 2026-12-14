From Coq Require Import String.
Open Scope string_scope.

Definition find_city (code : string) : option string :=
  if String.eqb code "BKY" then Some "Berkeley" else None.

Definition city_or_unknown (code : string) : string :=
  match find_city code with
  | Some city => city
  | None => "unknown"
  end.

Example known_city : city_or_unknown "BKY" = "Berkeley" := eq_refl.
Example missing_city : city_or_unknown "ZZZ" = "unknown" := eq_refl.
