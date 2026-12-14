my Int $probe-count = 0;

sub safeDivides(Int $divisor, Int $dividend --> Bool) {
    $divisor != 0 && ($dividend % $divisor == 0)
}

sub probeSideEffect(--> Bool) {
    $probe-count += 1;
    True
}

say safeDivides(0, 10);
say (True || probeSideEffect());
say $probe-count;
