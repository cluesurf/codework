sub inspectPrimes {
    my $primes = [2, 3, 5, 7, 11];
    ($primes.elems, $primes[0], $primes[*-1])
}

say inspectPrimes().join(', ');
