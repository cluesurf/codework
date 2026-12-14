color(red).
color(green).
color(blue).

allowed(blue).

main :-
    color(Choice),
    allowed(Choice),
    Choice == blue,
    format('chosen = ~w~n', [Choice]).
