sub safe-div(Numeric $numerator, Numeric $denominator) {
    return fail('#DIV/0!') if $denominator == 0;
    $numerator / $denominator
}

sub evaluate(Numeric $divisor) {
    my $quotient = safe-div(10, $divisor);
    return $quotient without $quotient;
    $quotient + 5
}

say evaluate(5);
my $error = evaluate(0);
say $error ~~ Failure ?? $error.exception.message !! $error;
