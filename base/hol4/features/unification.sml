open HolKernel boolLib bossLib pairTheory;

val left_term = ``(x : num, (3n, y : num))``;
val right_term = ``(10n, (z : num, 20n))``;

val subst_map = Unify.simp_unify_terms empty_tmset left_term right_term;
val unified_left = subst subst_map left_term;
val unified_right = subst subst_map right_term;
val unified_equal = aconv unified_left unified_right;

val mismatch_rejected =
  (Unify.simp_unify_terms empty_tmset ``(1n, 2n)`` ``(1n, 3n)``; false)
  handle HOL_ERR _ => true;
