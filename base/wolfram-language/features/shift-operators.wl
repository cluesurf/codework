(* BitShiftLeft and BitShiftRight perform signed shifts; masking emulates unsigned 32-bit shift *)
leftShifted = BitShiftLeft[3, 2];
arithmeticRight = BitShiftRight[-16, 2];
unsignedRight = BitShiftRight[BitAnd[-16, 16^^FFFFFFFF], 2];

Print[leftShifted];     (* 12 *)
Print[arithmeticRight]; (* -4 *)
Print[unsignedRight];   (* 1073741820 *)
