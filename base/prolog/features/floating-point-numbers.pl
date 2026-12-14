circle_area(Radius, Area) :-
    Area is 3.141592653589793 * Radius * Radius.

main :-
    set_prolog_flag(float_overflow, infinity),
    set_prolog_flag(float_zero_div, infinity),
    set_prolog_flag(float_undefined, nan),
    circle_area(2.5, Area),
    Infinity is 1.0 / 0.0,
    NotANumber is 0.0 / 0.0,
    abs(Area - 19.634954084936208) < 1.0e-12,
    Infinity > 1.0e300,
    NotANumber =\= NotANumber,
    format('area=~15f inf=~w nan_self_neq=true~n', [Area, Infinity]).
