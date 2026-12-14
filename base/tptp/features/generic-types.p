% TF1 polymorphic type parameter !>[T: $tType] for generic containers
tff(list_type, type, list: $tType > $tType).
tff(nil_type, type, nil: !>[T: $tType]: list(T)).
tff(cons_type, type, cons: !>[T: $tType]: ((T * list(T)) > list(T))).
tff(first_or_default_type, type,
    first_or_default: !>[T: $tType]: ((list(T) * T) > T)).

tff(fod_nil, axiom,
    ![T: $tType, Fallback: T]: (first_or_default(T, nil(T), Fallback) = Fallback) ).
tff(fod_cons, axiom,
    ![T: $tType, H: T, Xs: list(T), Fallback: T]:
      ( first_or_default(T, cons(T, H, Xs), Fallback) = H ) ).

tff(fod_check, conjecture,
    first_or_default($int, cons($int, 10, cons($int, 20, nil($int))), 0) = 10
  & first_or_default($i, nil($i), "none") = "none" ).
