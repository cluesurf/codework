:- object(floats).

    :- public([circle_area/2, demo/3]).

    circle_area(Radius, Area) :-
        Area is 3.141592653589793 * Radius * Radius.

    demo(Area, InfCheck, NanCheck) :-
        circle_area(2.5, Area),
        Inf is 1.0Inf,
        Nan is 1.5NaN,
        (Inf > 1.0e308 -> InfCheck = true ; InfCheck = false),
        (Nan =\= Nan -> NanCheck = true ; NanCheck = false).

:- end_object.
