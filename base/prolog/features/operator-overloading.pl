% Prolog's infix `+` builds a compound term usable for custom domain types.
:- op(700, xfx, vec_is).

Result vec_is Left + Right :-
    !,
    LeftValue vec_is Left,
    RightValue vec_is Right,
    LeftValue = vec2(X1, Y1),
    RightValue = vec2(X2, Y2),
    X is X1 + X2,
    Y is Y1 + Y2,
    Result = vec2(X, Y).
vec2(X, Y) vec_is vec2(X, Y).

main :-
    Sum vec_is vec2(1, 2) + vec2(3, 4),
    Sum == vec2(4, 6),
    writeln(Sum).
