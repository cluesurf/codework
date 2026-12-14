:- module pattern_matching.
:- interface.
:- import_module io.

:- func classify_score(int) = string.
:- pred main(io::di, io::uo) is det.

:- implementation.
:- import_module int, list, string.

classify_score(Score) =
    ( if Score = 100 then
        "perfect"
    else if Score >= 80, Score =< 99 then
        "strong"
    else if Score >= 60, Score =< 79 then
        "passing"
    else
        "retry"
    ).

main(!IO) :-
    io.format("100=%s 88=%s 65=%s 42=%s\n",
        [s(classify_score(100)), s(classify_score(88)),
         s(classify_score(65)), s(classify_score(42))], !IO).
