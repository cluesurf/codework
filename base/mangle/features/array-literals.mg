Decl primes(Ps) bound [fn:List(/number)].
primes([2, 3, 5, 7, 11]).

prime_stats(Len, First, Last) :-
  primes(Ps),
  Len = fn:list:len(Ps),
  First = fn:list:get(Ps, 0),
  Last = fn:list:get(Ps, fn:minus(Len, 1)).
