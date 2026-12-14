main :-
    Pair = ("Ada", 1843),
    (First, Second) = Pair,
    arg(1, Pair, PositionalFirst),
    arg(2, Pair, PositionalSecond),
    First == "Ada",
    Second =:= 1843,
    PositionalFirst == First,
    PositionalSecond =:= Second,
    format('first=~s second=~d~n', [First, Second]).
