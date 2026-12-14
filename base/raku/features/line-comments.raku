# Doubles an integer input and returns the scaled value.
sub doubleValue(Int $n --> Int) {
    return $n * 2; # Multiply input by 2
}

say doubleValue(6);
say doubleValue(-3);
