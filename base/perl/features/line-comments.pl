use v5.40;

# Multiply the supplied integer by two.
sub double_value($n) {
    return $n * 2; # double the input value
}

say double_value(6);
say double_value(-3);
