comment Construct a 5-element vector literal and inspect length and ends;
vars primes;
{2 3 5 7 11} -> primes;
datalength(primes) =>
subscrv(1, primes) =>
subscrv(datalength(primes), primes) =>
