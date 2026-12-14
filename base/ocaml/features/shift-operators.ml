let () =
  let shifted_left = 3 lsl 2 in
  let arith_right = (-16) asr 2 in
  let logical_right_32 = Int32.shift_right_logical (-16l) 2 in
  assert (shifted_left = 12);
  assert (arith_right = -4);
  assert (logical_right_32 = 1073741820l);
  Printf.printf "%d, %d, %ld\n" shifted_left arith_right logical_right_32
