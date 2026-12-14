define function prime-summary () => (len :: <integer>, first-el :: <integer>, last-el :: <integer>)
  let primes = #[2, 3, 5, 7, 11];
  values(primes.size, primes[0], primes.last)
end function;

prime-summary(); // 5, 2, 11
