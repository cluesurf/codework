use v5.40;

sub sum_positive(@items) {
    my $total = 0;
    for my $item (@items) {
        next if $item < 0;
        $total += $item;
    }
    return $total;
}

say sum_positive(3, -1, 4, -2, 5);
say sum_positive(-5, -1);
