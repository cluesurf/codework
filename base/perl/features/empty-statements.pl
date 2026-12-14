use v5.40;

sub sum_non_zero(@items) {
    my $total = 0;
    for my $item (@items) {
        if ($item == 0) {
            ;
        }
        else {
            $total += $item;
        }
    }
    return $total;
}

say sum_non_zero(0, 4, 0, 6);
say sum_non_zero(0, 0);
