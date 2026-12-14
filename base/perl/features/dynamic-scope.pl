use v5.40;

our $scale = 2;

sub scaled($value) {
    return $value * $scale;
}

sub with_scale_ten($value) {
    local $scale = 10;
    return scaled($value);
}

say scaled(4);
say with_scale_ten(4);
