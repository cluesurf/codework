:- object(shapes).

    :- public(area/2).

    area(circle(Radius), Area) :-
        Area is 3.141592653589793 * Radius * Radius.
    area(rect(Width, Height), Area) :-
        Area is Width * Height.

:- end_object.
