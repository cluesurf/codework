% Partial dict matching (:<) requires listed keys while ignoring extra keys.
handle(Event, X) :-
    _{type: "click", x: X} :< Event,
    !.
handle(_, -1).

main :-
    handle(_{type: "click", x: 42, y: 9, timestamp: 1700}, ClickX),
    handle(_{type: "hover", x: 10}, HoverX),
    ClickX =:= 42,
    HoverX =:= -1,
    format('click=~d hover=~d~n', [ClickX, HoverX]).
