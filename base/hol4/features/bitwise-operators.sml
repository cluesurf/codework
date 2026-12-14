open HolKernel boolLib bossLib wordsLib;

val mask_and = EVAL ``(0b1100w : word4) && 0b1010w``;
val mask_or  = EVAL ``(0b1100w : word4) !! 0b1010w``;
val mask_xor = EVAL ``(0b1100w : word4) ?? 0b1010w``;
val mask_not = EVAL ``~(0b1100w : word4)``;

val bitwise_check = prove (
  ``((0b1100w : word4) && 0b1010w = 8w) /\
    ((0b1100w : word4) !! 0b1010w = 14w) /\
    ((0b1100w : word4) ?? 0b1010w = 6w) /\
    (~(0b1100w : word4) = 3w)``,
  EVAL_TAC
);
