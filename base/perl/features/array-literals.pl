use v5.40;

sub inspect_primes() {
    my @primes = (2, 3, 5, 7, 11);
    return (scalar(@primes), $primes[0], $primes[-1]);
}

say join(", ", inspect_primes());
