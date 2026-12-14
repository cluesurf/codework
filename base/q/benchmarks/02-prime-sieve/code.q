/ Sieve of Eratosthenes in Kx Systems q
sievePrimes:{[limit]
  if[limit<2; :0 0 0];
  s:(limit+1)#1b;
  s[0 1]:0b;
  p:2;
  while[(p*p)<=limit;
    if[s p;
      cnt:1+(limit-p*p) div p;
      s[(p*p)+p*til cnt]:0b];
    p+:1];
  primes:where s;
  (count primes; last primes; sum primes)}
