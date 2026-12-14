sievePrimes:{[limit]
  $[limit<2; :0 0 0; ]
  s:(limit+1)#1
  s[0 1]:0
  p:2
  while[(p*p)<=limit;
    $[s[p]; [cnt:1+_(limit-p*p)%p; s[(p*p)+p*!cnt]:0]; ]
    p+:1]
  primes:&s
  (#primes; *|primes; +/primes)}
