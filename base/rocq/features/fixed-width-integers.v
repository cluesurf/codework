From Coq Require Import Int63 ZArith.
Open Scope Z_scope.

(* Primitive 63-bit machine integers (`Int63.int`) plus exact width-bounded wrappers. *)
Record FixedInt (bytes : nat) (lo hi : Z) := MkFixedInt {
  fixed_val : Z;
  fixed_bounds : andb (lo <=? fixed_val) (fixed_val <=? hi) = true
}.

Definition Int8 := FixedInt 1 (-128) 127.
Definition UInt16 := FixedInt 2 0 65535.
Definition Int64 := FixedInt 8 (-9223372036854775808) 9223372036854775807.

Definition small : Int8 := MkFixedInt 1 (-128) 127 127 eq_refl.
Definition port : UInt16 := MkFixedInt 2 0 65535 65535 eq_refl.
Definition counter : Int64 := MkFixedInt 8 (-9223372036854775808) 9223372036854775807 1000000000000 eq_refl.
Definition machine_word : Int63.int := 65535%int63.

Definition size_of {bytes : nat} {lo hi : Z} (_ : FixedInt bytes lo hi) : nat := bytes.

Example fixed_sizes :
  (size_of small, size_of port, size_of counter) = (1%nat, 2%nat, 8%nat) := eq_refl.
