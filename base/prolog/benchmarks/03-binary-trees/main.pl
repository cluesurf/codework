main :-
    current_prolog_flag(argv, Argv),
    parse_max_depth(Argv, MaxDepth),
    MinDepth = 4,
    EffectiveMax is max(MinDepth + 2, MaxDepth),
    StretchDepth is EffectiveMax + 1,
    make_tree(StretchDepth, StretchTree),
    check_tree(StretchTree, StretchCheck),
    format('stretch tree of depth ~d\t check: ~d~n', [StretchDepth, StretchCheck]),
    make_tree(EffectiveMax, LongLivedTree),
    sweep_depths(MinDepth, EffectiveMax, MinDepth),
    check_tree(LongLivedTree, LongCheck),
    format('long lived tree of depth ~d\t check: ~d~n', [EffectiveMax, LongCheck]),
    halt(0).

parse_max_depth([], 14) :- !.
parse_max_depth([Arg | _], Depth) :-
    (   catch(atom_number(Arg, Depth), _, fail),
        integer(Depth)
    ->  true
    ;   format(user_error, 'Invalid max_depth: ~w~n', [Arg]),
        halt(1)
    ).

make_tree(0, leaf) :- !.
make_tree(Depth, node(Left, Right)) :-
    Depth1 is Depth - 1,
    make_tree(Depth1, Left),
    make_tree(Depth1, Right).

check_tree(leaf, 1) :- !.
check_tree(node(Left, Right), Check) :-
    check_tree(Left, LeftCheck),
    check_tree(Right, RightCheck),
    Check is 1 + LeftCheck + RightCheck.

sweep_depths(Depth, EffectiveMax, MinDepth) :-
    Depth =< EffectiveMax,
    !,
    Shift is EffectiveMax - Depth + MinDepth,
    Iterations is 1 << Shift,
    run_iterations(Iterations, Depth, 0, Total),
    format('~d\t trees of depth ~d\t check: ~d~n', [Iterations, Depth, Total]),
    NextDepth is Depth + 2,
    sweep_depths(NextDepth, EffectiveMax, MinDepth).
sweep_depths(_, _, _).

run_iterations(0, _, Acc, Acc) :- !.
run_iterations(Remaining, Depth, Acc, Total) :-
    make_tree(Depth, Tree),
    check_tree(Tree, Check),
    Acc1 is Acc + Check,
    Remaining1 is Remaining - 1,
    run_iterations(Remaining1, Depth, Acc1, Total).
