split_sequence([Head | Tail], Head, Tail).

main :-
    split_sequence([10, 20, 30, 40], Head1, Tail1),
    split_sequence([7], Head2, Tail2),
    Head1 =:= 10,
    Tail1 == [20, 30, 40],
    Head2 =:= 7,
    Tail2 == [],
    format('~d ~w | ~d ~w~n', [Head1, Tail1, Head2, Tail2]).
