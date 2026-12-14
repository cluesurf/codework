open HolKernel boolLib bossLib arithmeticTheory integerTheory listTheory;

val has_length_def = Define `
  has_length (n : num) (xs : int list) <=> (LENGTH xs = n)
`;

fun transport eq_thm vec_thm =
  let
    val k = mk_var ("k", ``:num``)
    val template = mk_comb (mk_comb (``has_length``, k), rand (concl vec_thm))
  in
    SUBST [k |-> eq_thm] template vec_thm
  end

val eq_2_plus_1 = prove (``2n + 1 = 3``, EVAL_TAC);
val vec_thm = prove (``has_length (2 + 1) [10i; 20; 30]``, rw [has_length_def]);
val transported = transport eq_2_plus_1 vec_thm;
val identity = transport (REFL ``3n``) transported;
