byte cur_a = 0;
byte cur_b = 0;
byte sum_ab = 0;
byte sum_ba = 0;
byte sum_zero = 0;
bool checked = false;

active proctype arith_verifier() {
  byte rem;
  do
  :: d_step {
       checked = false;
       if
       :: cur_a = 0 :: cur_a = 1 :: cur_a = 2 :: cur_a = 3
       :: cur_a = 4 :: cur_a = 5 :: cur_a = 6
       fi;
       if
       :: cur_b = 0 :: cur_b = 1 :: cur_b = 2 :: cur_b = 3
       :: cur_b = 4 :: cur_b = 5 :: cur_b = 6
       fi;

       rem = cur_a;
       sum_ab = cur_b;
       do
       :: rem > 0 -> sum_ab++; rem--
       :: else -> break
       od;

       rem = cur_b;
       sum_ba = cur_a;
       do
       :: rem > 0 -> sum_ba++; rem--
       :: else -> break
       od;

       rem = cur_a;
       sum_zero = 0;
       do
       :: rem > 0 -> sum_zero++; rem--
       :: else -> break
       od;

       checked = true
     }
  od
}
