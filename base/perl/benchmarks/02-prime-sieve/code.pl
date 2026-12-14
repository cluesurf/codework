use strict;
use warnings;

sub solve_sieve {
    my ($limit) = @_;
    return (0, 0, 0) if $limit < 2;

    my $comp = '';
    vec($comp, $limit, 1) = 0;

    my $root = int(sqrt($limit));
    for (my $p = 2; $p <= $root; $p++) {
        next if vec($comp, $p, 1);
        for (my $m = $p * $p; $m <= $limit; $m += $p) {
            vec($comp, $m, 1) = 1;
        }
    }

    my $count = 0;
    my $last_prime = 0;
    my $sum = 0;

    for (my $i = 2; $i <= $limit; $i++) {
        if (!vec($comp, $i, 1)) {
            $count++;
            $last_prime = $i;
            $sum += $i;
        }
    }

    return ($count, $last_prime, $sum);
}

1;
