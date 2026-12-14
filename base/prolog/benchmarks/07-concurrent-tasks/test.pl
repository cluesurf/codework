:- consult(code).

main :-
    current_prolog_flag(argv, Argv),
    parse_args(Argv, BaseUrl, JobsFile, Concurrency),
    run_concurrent_tasks(BaseUrl, JobsFile, Concurrency),
    halt(0).

parse_args([BaseAtom, JobsAtom | Rest], BaseStr, JobsStr, Concurrency) :-
    !,
    atom_string(BaseAtom, BaseStr),
    atom_string(JobsAtom, JobsStr),
    (   Rest = [ConcAtom | _],
        catch(atom_number(ConcAtom, ConcVal), _, fail),
        integer(ConcVal),
        ConcVal >= 1
    ->  Concurrency = ConcVal
    ;   Concurrency = 4
    ).
parse_args(_, _, _, _) :-
    format(user_error, 'Usage: main.pl <base_url> <jobs_file> <concurrency>~n', []),
    halt(1).
