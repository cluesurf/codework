% Lowercase Greek letters lex as atoms; uppercase Greek letters lex as variables.
π(3.14159).

circle_area(Radius, Area) :-
    π(Π),
    Δ is Radius * Radius,
    Area is Π * Δ.

main :-
    circle_area(2, AreaTwo),
    circle_area(1, AreaOne),
    abs(AreaTwo - 12.56636) < 1.0e-9,
    abs(AreaOne - 3.14159) < 1.0e-9,
    format('area(2) = ~5f, area(1) = ~5f~n', [AreaTwo, AreaOne]).
