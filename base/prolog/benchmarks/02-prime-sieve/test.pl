:- consult(code).

main :-
    current_prolog_flag(argv, Argv),
    parse_limit(Argv, Limit),
    sieve_primes(Limit, Count, LastPrime, Sum),
    format('~d ~d ~d~n', [Count, LastPrime, Sum]),
    halt(0).

parse_limit([], 1000000) :- !.
parse_limit([Arg | _], Limit) :-
    (   catch(atom_number(Arg, Limit), _, fail),
        integer(Limit),
        Limit >= 0
    ->  true
    ;   format(user_error, 'Invalid limit: ~w~n', [Arg]),
        halt(1)
    ).
