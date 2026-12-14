open HolKernel boolLib bossLib wordsLib;

val small_def   = Define `small : word8 = 127w`;
val port_def    = Define `port : word16 = 65535w`;
val counter_def = Define `counter : word64 = 1000000000000w`;

val widths_verified = prove (
  ``(dimindex (:8) DIV 8 = 1) /\
    (dimindex (:16) DIV 8 = 2) /\
    (dimindex (:64) DIV 8 = 8)``,
  EVAL_TAC
);
