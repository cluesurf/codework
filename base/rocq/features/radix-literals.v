From Coq Require Import String BinaryString OctalString HexString.
Open Scope string_scope.

Definition from_binary : nat := BinaryString.to_nat "0b101010".
Definition from_octal : nat := OctalString.to_nat "0o52".
Definition from_hex : nat := 0x2A.

Example all_equal_forty_two :
  from_binary = 42 /\ from_octal = 42 /\ from_hex = 42 :=
  conj eq_refl (conj eq_refl eq_refl).
