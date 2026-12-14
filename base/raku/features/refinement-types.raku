subset NonZero of Int where * != 0;

sub divide(Int $numerator, NonZero $denominator --> Int) {
    $numerator div $denominator
}

say divide(20, 4);

try {
    divide(20, 0);
    CATCH {
        when X::TypeCheck { say 'refinement type error' }
    }
}
