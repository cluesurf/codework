unpack_demo(X, Y, Name, Score) :-
    Point = point(3, 4),
    Entry = ("Ada", 42),
    point(X, Y) = Point,
    (Name, Score) = Entry.

main :-
    unpack_demo(X, Y, Name, Score),
    X =:= 3,
    Y =:= 4,
    Name == "Ada",
    Score =:= 42,
    format('point=(~d,~d) entry=(~s,~d)~n', [X, Y, Name, Score]).
