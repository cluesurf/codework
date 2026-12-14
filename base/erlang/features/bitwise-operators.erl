-module(bitwise_operators).
-export([demo/0]).

demo() ->
    MaskA = 2#1100,
    MaskB = 2#1010,
    AndRes = MaskA band MaskB,
    OrRes = MaskA bor MaskB,
    XorRes = MaskA bxor MaskB,
    Not4Bit = (bnot MaskA) band 2#1111,
    {AndRes, OrRes, XorRes, Not4Bit}.
