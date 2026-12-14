open HolKernel boolLib bossLib wordsLib;

val left_shift  = EVAL ``(3w : word32) << 2``;
val arith_right = EVAL ``(-16w : word32) >> 2``;
val logic_right = EVAL ``(-16w : word32) >>> 2``;

val shifts_verified = prove (
  ``((3w : word32) << 2 = 12w) /\
    ((-16w : word32) >> 2 = -4w) /\
    ((-16w : word32) >>> 2 = 1073741820w)``,
  EVAL_TAC
);
