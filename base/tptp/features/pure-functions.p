% TPTP functions are pure mathematical mappings with zero side effects
tff(square_sum_type, type, square_sum: ($int * $int) > $int).

tff(square_sum_def, axiom,
    ![A: $int, B: $int]:
      ( square_sum(A, B) = $sum($product(A, A), $product(B, B)) ) ).

tff(square_sum_check, conjecture,
    square_sum(3, 4) = 25 ).
