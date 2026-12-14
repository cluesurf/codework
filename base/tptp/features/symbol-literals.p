% Atomic constants are interned symbols compared by syntactic identity
fof(left_symbol, axiom, left = ready).
fof(right_symbol, axiom, right = ready).
fof(other_symbol, axiom, other = paused).
fof(distinct_symbols, axiom, ready != paused).

fof(symbol_identity_check, conjecture,
    left = right & left != other ).
