% term_expansion/2 runs at compile time to transform syntax into clauses.
term_expansion(make_getters(Name, Fields), Clauses) :-
    length(Fields, Arity),
    findall(Head, (
        nth1(Index, Fields, Field),
        atom_concat(get_, Field, GetterName),
        functor(Struct, Name, Arity),
        arg(Index, Struct, Value),
        Head =.. [GetterName, Struct, Value]
    ), Clauses).

make_getters(point, [x, y]).

main :-
    Point = point(3, 8),
    get_x(Point, X),
    get_y(Point, Y),
    X =:= 3,
    Y =:= 8,
    format('x=~d y=~d~n', [X, Y]).
