my Int $*scale = 2;

sub scaled(Int $value --> Int) {
    $value * $*scale
}

sub withScaleTen(Int $value --> Int) {
    my Int $*scale = 10;
    scaled($value)
}

say scaled(4);
say withScaleTen(4);
