% First-order unification solves structural term equations simultaneously
fof(pair_injective, axiom,
    ![A, B, C, D]: (pair(A, B) = pair(C, D) => (A = C & B = D)) ).

fof(node_injective, axiom,
    ![A, B, C, D]: (node(A, B) = node(C, D) => (A = C & B = D)) ).

fof(unify_structured_term, conjecture,
    ?[X, Y, Z]:
      ( pair(X, node(3, Y)) = pair(10, node(Z, 20))
      & X = 10 & Z = 3 & Y = 20 ) ).
