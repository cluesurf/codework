% $int supports exact arbitrary-precision integer literals and arithmetic
tff(pow2_type, type, pow2: $int > $int).
tff(fact_type, type, fact: $int > $int).

tff(pow2_zero, axiom, pow2(0) = 1).
tff(pow2_step, axiom, ![N: $int]: ($greater(N, 0) => pow2(N) = $product(2, pow2($difference(N, 1))))).
tff(fact_zero, axiom, fact(0) = 1).
tff(fact_step, axiom, ![N: $int]: ($greater(N, 0) => fact(N) = $product(N, fact($difference(N, 1))))).

tff(bigint_check, conjecture,
    pow2(100) = 1267650600228229401496703205376
  & fact(30) = 265252859812191058636308480000000 ).
