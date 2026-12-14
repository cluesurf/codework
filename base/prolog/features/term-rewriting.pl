rewrite_step(add(zero, Y), Y).
rewrite_step(add(s(X), Y), s(add(X, Y))).
rewrite_step(s(X), s(Next)) :- rewrite_step(X, Next).

normalize(Term, NormalForm) :-
    rewrite_step(Term, Next),
    !,
    normalize(Next, NormalForm).
normalize(Term, Term).

main :-
    normalize(add(s(s(zero)), s(zero)), Three),
    normalize(add(zero, s(zero)), One),
    Three == s(s(s(zero))),
    One == s(zero),
    format('~w | ~w~n', [Three, One]).
