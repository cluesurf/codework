main :-
    current_prolog_flag(argv, Argv),
    parse_limit(Argv, Limit),
    run_sieve(Limit),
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

run_sieve(Limit) :-
    Limit < 2,
    !,
    format('0 0 0~n', []).
run_sieve(Limit) :-
    Size is Limit + 1,
    functor(Flags, sieve, Size),
    sieve_loop(2, Limit, Flags),
    collect_primes(2, Limit, Flags, 0, 0, 0, Count, LastPrime, Sum),
    format('~d ~d ~d~n', [Count, LastPrime, Sum]).

sieve_loop(P, Limit, Flags) :-
    P * P =< Limit,
    !,
    Idx is P + 1,
    arg(Idx, Flags, Val),
    (   var(Val)
    ->  Start is P * P,
        mark_multiples(Start, P, Limit, Flags)
    ;   true
    ),
    P1 is P + 1,
    sieve_loop(P1, Limit, Flags).
sieve_loop(_, _, _).

mark_multiples(M, Step, Limit, Flags) :-
    M =< Limit,
    !,
    Idx is M + 1,
    arg(Idx, Flags, Val),
    (   var(Val)
    ->  nb_setarg(Idx, Flags, 0)
    ;   true
    ),
    M1 is M + Step,
    mark_multiples(M1, Step, Limit, Flags).
mark_multiples(_, _, _, _).

collect_primes(I, Limit, Flags, Count0, Last0, Sum0, Count, Last, Sum) :-
    I =< Limit,
    !,
    Idx is I + 1,
    arg(Idx, Flags, Val),
    (   var(Val)
    ->  Count1 is Count0 + 1,
        Last1 = I,
        Sum1 is Sum0 + I
    ;   Count1 = Count0,
        Last1 = Last0,
        Sum1 = Sum0
    ),
    I1 is I + 1,
    collect_primes(I1, Limit, Flags, Count1, Last1, Sum1, Count, Last, Sum).
collect_primes(_, _, _, Count, Last, Sum, Count, Last, Sum).
