sub circleArea(Num $radius --> Num) {
    3.141592653589793e0 * $radius * $radius
}

my Num $overflow      = 1e0 / 0e0;
my Num $indeterminate = 0e0 / 0e0;

say circleArea(2.5e0);
say $overflow;
say $indeterminate.isNaN;
say $indeterminate != $indeterminate;
