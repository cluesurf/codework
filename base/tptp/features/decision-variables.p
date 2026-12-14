% Existential $int variables constrained by linear arithmetic bounds
tff(solve_decision_vars, conjecture,
    ?[X: $int, Y: $int]:
      ( $lesseq(1, X) & $lesseq(X, 5)
      & $lesseq(1, Y) & $lesseq(Y, 5)
      & $sum(X, Y) = 7
      & $less(X, Y) ) ).
