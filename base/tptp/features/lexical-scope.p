tff(base_type, type, base: $int).
tff(add_base_type, type, add_base: $int > $int).
tff(caller_type, type, caller: $int).

tff(base_def, axiom, base = 10).
tff(add_base_def, axiom, ![X: $int]: (add_base(X) = $sum(X, base))).

% Local $let binding for base does not alter add_base's lexical base = 10
tff(caller_def, axiom,
    caller = $let(base: $int, base := 100, add_base(5)) ).

tff(lexical_scope_check, conjecture, caller = 15 ).
