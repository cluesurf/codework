%%! add_pair(+X:integer, +Y:integer, -Sum:integer) is det.
%%! add_pair(+X:integer, -Y:integer, +Sum:integer) is det.
%  Prolog documents modes in PlDoc comments and dispatches on runtime
%  instantiation with nonvar/1 when static mode checking is not built in.
add_pair(X, Y, Sum) :-
    nonvar(X), nonvar(Y),
    !,
    Sum is X + Y.
add_pair(X, Y, Sum) :-
    nonvar(X), nonvar(Sum),
    Y is Sum - X.

main :-
    add_pair(4, 6, Sum),
    add_pair(4, Missing, 10),
    Sum =:= 10,
    Missing =:= 6,
    format('sum=~d missing=~d~n', [Sum, Missing]).
