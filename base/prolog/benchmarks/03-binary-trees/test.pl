:- consult(code).

main :-
    current_prolog_flag(argv, Argv),
    parse_max_depth(Argv, MaxDepth),
    run_binary_trees(MaxDepth),
    halt(0).

parse_max_depth([], 14) :- !.
parse_max_depth([Arg | _], Depth) :-
    (   catch(atom_number(Arg, Depth), _, fail),
        integer(Depth)
    ->  true
    ;   format(user_error, 'Invalid max_depth: ~w~n', [Arg]),
        halt(1)
    ).
