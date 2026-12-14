NB. Extended integers (x suffix) grow automatically beyond 64 bits with exact digits.
pow2_100 =: 2x ^ 100
fact_30 =: ! 30x

expected_pow =: 1267650600228229401496703205376x
expected_fact =: 265252859812191058636308480000000x
ok =: (pow2_100 = expected_pow) *. (fact_30 = expected_fact)
