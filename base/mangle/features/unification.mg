Decl structured(Term).
structured(fn:pair(10, fn:pair(3, 20))).

# Structural unification binds X = 10, Z = 3, and Y = 20 simultaneously.
unified(X, Y, Z) :-
  structured(Term),
  :match_pair(Term, X, Inner),
  :match_pair(Inner, Z, Y).
