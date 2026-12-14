open HolKernel boolLib bossLib;

val _ = Datatype `peano = Zero | S peano`;

val peano_add_def = Define `
  (peano_add Zero y = y) /\
  (peano_add (S x) y = S (peano_add x y))
`;

val two_plus_one = REWRITE_CONV [peano_add_def] ``peano_add (S (S Zero)) (S Zero)``;
val zero_plus_one = REWRITE_CONV [peano_add_def] ``peano_add Zero (S Zero)``;
