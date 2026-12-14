thf(apply_twice_type, type,
    apply_twice: ($int > $int) > ($int > $int)).

thf(apply_twice_def, axiom,
    ![F: $int > $int, V: $int]:
      ( (apply_twice @ F @ V) = (F @ (F @ V)) ) ).

thf(apply_twice_check, conjecture,
    (apply_twice @ (^[X: $int]: $sum(X, 3)) @ 4) = 10 ).
