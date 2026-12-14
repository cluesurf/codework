use v5.40;

sub sum_powers_below($limit) {
    my $total = 0;
    for (my $x = 1; $x < $limit; $x *= 2) {
        $total += $x;
    }
    return $total;
}

say sum_powers_below(100);
say sum_powers_below(10);
