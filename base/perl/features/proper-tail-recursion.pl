use v5.40;

sub sum_to {
    my ($n, $accumulator) = @_;
    return $accumulator if $n == 0;
    @_ = ($n - 1, $accumulator + $n);
    goto &sum_to;
}

say sum_to(100_000, 0);
