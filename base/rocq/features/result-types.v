From Coq Require Import String DecimalString.
Open Scope string_scope.

(* Tagged Result type as provided by `coq-ext-lib` / `coq-stdpp` error modules. *)
Inductive Result (T E : Type) : Type :=
| Ok : T -> Result T E
| Err : E -> Result T E.

Arguments Ok {T E} _.
Arguments Err {T E} _.

Definition parse_port (text : string) : Result nat string :=
  match NilZero.uint_of_string text with
  | None => Err "invalid port"
  | Some d =>
      let port := Nat.of_uint d in
      if andb (Nat.leb 1 port) (Nat.leb port 65535)
      then Ok port
      else Err "out of range"
  end.

Example port_valid : parse_port "8080" = Ok 8080 := eq_refl.
Example port_zero : parse_port "0" = Err "out of range" := eq_refl.
Example port_bad : parse_port "abc" = Err "invalid port" := eq_refl.
