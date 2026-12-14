:- consult(code).

main :-
    current_prolog_flag(argv, Argv),
    parse_args(Argv, InputFile, TopN),
    run_word_frequency(InputFile, TopN),
    halt(0).

parse_args([InputFile], InputFile, 10) :- !.
parse_args([InputFile, TopAtom | _], InputFile, TopN) :-
    (   catch(atom_number(TopAtom, TopN), _, fail),
        integer(TopN),
        TopN >= 0
    ->  true
    ;   format(user_error, 'Invalid top_n: ~w~n', [TopAtom]),
        halt(1)
    ).
parse_args(_, _, _) :-
    format(user_error, 'Usage: main.pl <input_file> [top_n]~n', []),
    halt(1).
