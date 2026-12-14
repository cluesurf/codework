From Coq Require Import ZArith String DecimalString.
Open Scope Z_scope.

Definition parse_decimal (s : string) : Z :=
  match NilZero.int_of_string s with
  | Some d => Z.of_int d
  | None => 0
  end.

Definition shadowed_result : Z :=
  let value := "42"%string in
  let value := parse_decimal value in
  let value := value * 2 in
  value.

Example shadowed_eighty_four : shadowed_result = 84 := eq_refl.
