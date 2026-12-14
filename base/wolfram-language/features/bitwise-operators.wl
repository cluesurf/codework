(* Built-in bitwise operations transform exact integer bit patterns *)
maskA = 2^^1100;
maskB = 2^^1010;

Print[BitAnd[maskA, maskB]];           (* 8  *)
Print[BitOr[maskA, maskB]];            (* 14 *)
Print[BitXor[maskA, maskB]];           (* 6  *)
Print[BitAnd[BitNot[maskA], 2^^1111]]; (* 3  *)
