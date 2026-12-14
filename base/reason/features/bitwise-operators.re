let () = {
  let maskA = 0b1100;
  let maskB = 0b1010;
  let bitAnd = maskA land maskB;
  let bitOr = maskA lor maskB;
  let bitXor = maskA lxor maskB;
  let bitNot = lnot(maskA) land 0b1111;
  assert(bitAnd == 8);
  assert(bitOr == 14);
  assert(bitXor == 6);
  assert(bitNot == 3);
  Printf.printf("%d, %d, %d, %d\n", bitAnd, bitOr, bitXor, bitNot);
};
