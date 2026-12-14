% In Prolog, `^` is right-associative (xfy) while `**` is non-associative (xfx).
% Unary minus binds looser than `^` on variables (-X ^ 2 == -(X ^ 2)), whereas
% `-2` lexes as a single negative integer literal ((-2) ^ 2 == 4).
main :-
    RightAssoc is 2 ^ 3 ^ 2,
    Power is 3 ** 4,
    Base = 2,
    NegatedVar is -Base ^ 2,
    NegatedLiteral is -2 ^ 2,
    RightAssoc =:= 512,
    Power =:= 81,
    NegatedVar =:= -4,
    NegatedLiteral =:= 4,
    format('~d ~d ~d ~d~n', [RightAssoc, Power, NegatedVar, NegatedLiteral]).
