use v5.40;

my $probe_count = 0;

sub safe_divides($divisor, $dividend) {
    return $divisor != 0 && ($dividend % $divisor == 0);
}

sub probe_side_effect() {
    $probe_count += 1;
    return true;
}

say safe_divides(0, 10) ? "true" : "false";
say (true || probe_side_effect() ? "true" : "false");
say $probe_count;
