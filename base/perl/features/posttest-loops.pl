use v5.40;

sub count_digits($n) {
    my $digits = 0;
    do {
        $digits += 1;
        $n = int($n / 10);
    } while ($n > 0);
    return $digits;
}

say count_digits(0);
say count_digits(4096);
