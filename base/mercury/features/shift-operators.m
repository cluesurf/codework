:- module shift_operators.
:- interface.
:- import_module io.

:- pred main(io::di, io::uo) is det.

:- implementation.
:- import_module int, list, string, uint32.

main(!IO) :-
    Left = 3 << 2,
    ArithmeticRight = -16 >> 2,
    LogicalRight = uint32.cast_from_int(-16) >> 2,
    io.format("left=%d arith_right=%d logical_right=%u\n",
        [i(Left), i(ArithmeticRight), u32(LogicalRight)], !IO).
