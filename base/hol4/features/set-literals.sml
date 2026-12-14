open HolKernel boolLib bossLib pred_setTheory stringTheory;

val tags_def = Define `
  tags = {"red"; "blue"; "red"; "green"}
`;

val unique_tag_count = prove (
  ``CARD tags = 3``,
  EVAL_TAC
);
