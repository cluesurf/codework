unit module code;

sub sieve-primes(Int:D $limit) is export {
    return (0, 0, 0) if $limit < 2;

    my buf8 $composite = buf8.allocate($limit + 1, 0);
    $composite[0] = 1;
    $composite[1] = 1;

    my int $factor = 2;
    while $factor * $factor <= $limit {
        if $composite[$factor] == 0 {
            my int $multiple = $factor * $factor;
            while $multiple <= $limit {
                $composite[$multiple] = 1;
                $multiple += $factor;
            }
        }
        $factor += 1;
    }

    my int $count = 0;
    my int $last-prime = 0;
    my Int $total = 0;
    my int $candidate = 2;
    while $candidate <= $limit {
        if $composite[$candidate] == 0 {
            $count += 1;
            $last-prime = $candidate;
            $total += $candidate;
        }
        $candidate += 1;
    }

    ($count, $last-prime, $total)
}
