From Coq Require Import Ascii Byte List String.
Import ListNotations.
Open Scope char_scope.

Definition letter : ascii := "A".
Definition ascii_code_point (c : ascii) : nat := nat_of_ascii c.

(* UTF-8 two-byte scalar decoder for Unicode characters such as Greek Omega. *)
Definition utf8_code_point (s : string) : nat :=
  match list_byte_of_string s with
  | b1 :: b2 :: nil =>
      let hi := Byte.to_nat b1 - 192 in
      let lo := Byte.to_nat b2 - 128 in
      hi * 64 + lo
  | b1 :: nil => Byte.to_nat b1
  | _ => 0
  end.

Definition omega : string := "Ω"%string.

Example letter_code : ascii_code_point letter = 65 := eq_refl.
Example omega_code : utf8_code_point omega = 937 := eq_refl.
