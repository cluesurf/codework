:- module bitwise_operators.
:- interface.
:- import_module io.

:- pred main(io::di, io::uo) is det.

:- implementation.
:- import_module int, list, string.

main(!IO) :-
    MaskA = 0b1100,
    MaskB = 0b1010,
    BitAnd = MaskA /\ MaskB,
    BitOr = MaskA \/ MaskB,
    BitXor = MaskA `xor` MaskB,
    BitNot = (\ MaskA) /\ 0b1111,
    io.format("and=%d or=%d xor=%d not=%d\n",
        [i(BitAnd), i(BitOr), i(BitXor), i(BitNot)], !IO).
