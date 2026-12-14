% All bindings in TPTP are immutable logical constants and scoped lets
tff(base_type, type, base: $int).
tff(next_type, type, next: $int).
tff(counter_type, type, counter: $int > $int).

tff(base_def, axiom, base = 10).
tff(next_def, axiom, next = $sum(base, 5)).
tff(counter_step, axiom, counter(0) = 0 & counter(1) = 1 & counter(2) = 2).

tff(immutable_check, conjecture,
    next = 15 & counter(2) = 2 ).
