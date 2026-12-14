triple("first", 42, "third").

# Wildcard `_` matches any value in discarded slots without unused-variable warnings.
middle(Y) :-
  triple(_, Y, _).
