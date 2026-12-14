use v5.40;

sub halvings($n) {
    my $steps = 0;
    while ($n > 1) {
        $n = int($n / 2);
        $steps += 1;
    }
    return $steps;
}

say halvings(16);
say halvings(1);
