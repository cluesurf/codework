use code;

sub MAIN(Int $limit = 1_000_000) {
    my ($count, $last-prime, $total) = sieve-primes($limit);
    say "$count $last-prime $total";
}
