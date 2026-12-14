/*@ axiomatic BigInt {
  @   logic integer pow2(integer k);
  @   axiom pow2_zero: pow2(0) == 1;
  @   axiom pow2_step: \forall integer k; k >= 0 ==> pow2(k + 1) == 2 * pow2(k);
  @   logic integer fact(integer n);
  @   axiom fact_zero: fact(0) == 1;
  @   axiom fact_step: \forall integer n; n >= 0 ==> fact(n + 1) == (n + 1) * fact(n);
  @ }
  @ lemma big_exact: pow2(100) == 1267650600228229401496703205376;
  @ lemma fact_30_gt: fact(30) > pow2(100);
  @*/
