open HolKernel boolLib bossLib arithmeticTheory pairTheory relationTheory;

val ack_def = tDefine "ack" `
  (ack (0n, n) = n + 1) /\
  (ack (SUC m, 0) = ack (m, 1)) /\
  (ack (SUC m, SUC n) = ack (m, ack (SUC m, n)))
` (
  WF_REL_TAC `measure FST LEX measure SND` >>
  rw []
);

val ack_2_3 = EVAL ``ack (2, 3)``;

val ack_verified = prove (
  ``ack (2, 3) = 9``,
  EVAL_TAC
);
