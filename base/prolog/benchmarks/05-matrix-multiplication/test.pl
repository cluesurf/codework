:- consult(code).

main :-
    current_prolog_flag(argv, Argv),
    parse_args(Argv, InputFile),
    run_matrix_multiplication(InputFile),
    halt(0).

parse_args([InputFile | _], InputFile) :- !.
parse_args(_, _) :-
    format(user_error, 'Usage: main.pl <input_file>~n', []),
    halt(1).
