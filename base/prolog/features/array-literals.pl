inspect_primes((Length, First, Last)) :-
    Primes = [2, 3, 5, 7, 11],
    length(Primes, Length),
    Primes = [First | _],
    last(Primes, Last).

main :-
    inspect_primes(Summary),
    Summary == (5, 2, 11),
    writeln(Summary).
