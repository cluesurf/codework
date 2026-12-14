tff(compute_scaled_type, type,
    compute_scaled: ($int * $int * $int) > $int).

% Built-in arithmetic functors apply in prefix position without ambiguity
tff(compute_scaled_def, axiom,
    ![A: $int, B: $int, C: $int]:
      ( compute_scaled(A, B, C) = $product($sum(A, B), C) ) ).

tff(compute_scaled_check, conjecture,
    compute_scaled(3, 4, 5) = 35 ).
