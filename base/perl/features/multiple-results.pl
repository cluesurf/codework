use v5.40;

sub divmod($dividend, $divisor) {
    return (int($dividend / $divisor), $dividend % $divisor);
}

my ($quotient, $remainder) = divmod(17, 5);
say "$quotient, $remainder";
