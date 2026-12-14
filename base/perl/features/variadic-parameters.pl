use v5.40;

sub sum_all(@values) {
    my $total = 0;
    for my $value (@values) {
        $total += $value;
    }
    return $total;
}

say sum_all(1, 2, 3, 4);
say sum_all();
