% `div` rounds toward negative infinity; `//` truncates toward zero.
main :-
    PosFloor is 7 div 2,
    NegFloor is -7 div 2,
    BothNegFloor is -7 div -2,
    NegTrunc is -7 // 2,
    PosFloor =:= 3,
    NegFloor =:= -4,
    BothNegFloor =:= 3,
    NegTrunc =:= -3,
    format('div=(~d,~d,~d) trunc=~d~n', [PosFloor, NegFloor, BothNegFloor, NegTrunc]).
