use v5.40;

sub sum_even_range($start, $end, $step) {
    my $total = 0;
    for my $value (grep { ($_ - $start) % $step == 0 } $start .. $end) {
        $total += $value;
    }
    return $total;
}

say sum_even_range(2, 10, 2);
