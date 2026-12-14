# Point2D is transparently represented as fn:Pair(/float64, /float64).
Decl point(P) bound [fn:Pair(/float64, /float64)].
Decl manhattan(P, Dist) bound [fn:Pair(/float64, /float64), /float64].

point(fn:pair(3.0, 4.0)).

manhattan(P, Dist) :-
  point(P),
  :match_pair(P, X, Y),
  Dist = fn:float:plus(X, Y).
