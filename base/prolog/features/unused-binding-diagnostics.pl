:- style_check(+singleton).

compute_area(Width, Height, Area) :-
    % Writing `Extra is Width + Height` emits the compiler diagnostic:
    % Warning: Singleton variables: [Extra]
    _Extra is Width + Height,
    Area is Width * Height.

main :-
    compute_area(6, 7, Area),
    Area =:= 42,
    format('area=~d~n', [Area]).
