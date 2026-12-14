use v5.40;

package ErrorValue {
    use overload
        "+"      => sub ($self, @) { return $self; },
        '""'     => sub ($self, @) { return $$self; },
        fallback => 1;

    sub new($class, $code) { return bless \$code, $class; }
}

sub divide_safe($numerator, $divisor) {
    return ErrorValue->new("#DIV/0!") if $divisor == 0;
    return $numerator / $divisor;
}

say divide_safe(10, 5) + 5;
say divide_safe(10, 0) + 5;
