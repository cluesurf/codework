use v5.40;
use bigint;

sub factorial($n) {
    my $product = 1;
    for my $factor (2 .. $n) {
        $product *= $factor;
    }
    return $product;
}

say 2 ** 100;
say factorial(30);
