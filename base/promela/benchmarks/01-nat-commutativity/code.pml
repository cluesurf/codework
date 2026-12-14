inline add_nat(left_val, right_val, out_sum) {
  byte rem_tmp = left_val;
  out_sum = right_val;
  do
  :: rem_tmp > 0 ->
       out_sum = out_sum + 1;
       rem_tmp = rem_tmp - 1
  :: rem_tmp == 0 -> break
  od
}
