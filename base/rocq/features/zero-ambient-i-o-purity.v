From Coq Require Import Ascii String.
Open Scope string_scope.

Module Normalize.
  Definition lower_ascii (c : ascii) : ascii :=
    let n := nat_of_ascii c in
    if andb (Nat.leb 65 n) (Nat.leb n 90) then ascii_of_nat (n + 32) else c.

  Fixpoint drop_spaces (s : string) : string :=
    match s with
    | EmptyString => EmptyString
    | String c rest =>
        if Nat.eqb (nat_of_ascii c) 32 then drop_spaces rest
        else String (lower_ascii c) (drop_spaces rest)
    end.

  (* Gallina exposes no clock, filesystem, or environment I/O primitives. *)
  Definition normalize_name (s : string) : string := drop_spaces s.
End Normalize.

Example pure_normalize : Normalize.normalize_name " Ada " = "ada" := eq_refl.
