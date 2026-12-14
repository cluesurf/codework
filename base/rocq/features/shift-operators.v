From Coq Require Import Int63 ZArith.

Definition left_shift : Int63.int := (3 << 2)%int63.
Definition arith_right_shift : Z := Z.shiftr (-16)%Z 2%Z.
Definition logical_right_shift_32 : Z :=
  Z.shiftr (Z.land (-16)%Z 4294967295%Z) 2%Z.

Example check_left : left_shift = 12%int63 := eq_refl.
Example check_asr : arith_right_shift = (-4)%Z := eq_refl.
Example check_lsr : logical_right_shift_32 = 1073741820%Z := eq_refl.
