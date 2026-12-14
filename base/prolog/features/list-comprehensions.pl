% Prolog expresses list comprehensions with findall/3 over a generator goal.
even_squares(Low, High, Squares) :-
    findall(Square, (
        between(Low, High, Number),
        0 =:= Number mod 2,
        Square is Number * Number
    ), Squares).

main :-
    even_squares(1, 10, Squares),
    Squares == [4, 16, 36, 64, 100],
    writeln(Squares).
