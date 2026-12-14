main :-
    MaskA = 0b1100,
    MaskB = 0b1010,
    BitAnd is MaskA /\ MaskB,
    BitOr  is MaskA \/ MaskB,
    BitXor is MaskA xor MaskB,
    BitNot is (\ MaskA) /\ 0b1111,
    BitAnd =:= 8,
    BitOr  =:= 14,
    BitXor =:= 6,
    BitNot =:= 3,
    format('and=~d or=~d xor=~d not4=~d~n', [BitAnd, BitOr, BitXor, BitNot]).
