main :-
    LeftShift is 3 << 2,
    ArithRight is -16 >> 2,
    LogicalRight32 is ((-16) /\ 0xFFFFFFFF) >> 2,
    LeftShift =:= 12,
    ArithRight =:= -4,
    LogicalRight32 =:= 1073741820,
    format('left=~d arith=~d logical32=~d~n', [LeftShift, ArithRight, LogicalRight32]).
