:- use_module(library(chr)).
:- chr_constraint leq/2.

leq(X, Y), leq(Y, X) <=> X = Y.

main :-
    leq(A, B),
    leq(B, A),
    A == B,
    findall(Constraint, find_chr_constraint(Constraint), Remaining),
    Remaining == [],
    format('unified=true remaining=~w~n', [Remaining]).
