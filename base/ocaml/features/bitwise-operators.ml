let () =
  let mask_a = 0b1100 in
  let mask_b = 0b1010 in
  let bit_and = mask_a land mask_b in
  let bit_or = mask_a lor mask_b in
  let bit_xor = mask_a lxor mask_b in
  let bit_not4 = lnot mask_a land 0b1111 in
  assert (bit_and = 8);
  assert (bit_or = 14);
  assert (bit_xor = 6);
  assert (bit_not4 = 3);
  Printf.printf "%d, %d, %d, %d\n" bit_and bit_or bit_xor bit_not4
