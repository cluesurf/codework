area(circle(Radius), Area) :-
    Area is pi * Radius * Radius.
area(rect(Width, Height), Area) :-
    Area is Width * Height.

main :-
    area(rect(3, 4), RectArea),
    area(circle(2), CircleArea),
    RectArea =:= 12,
    abs(CircleArea - 12.566370614359172) < 1.0e-9,
    format('rect=~w circle=~3f~n', [RectArea, CircleArea]).
