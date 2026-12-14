use v5.40;

sub apply_twice($operation, $value) {
    return $operation->($operation->($value));
}

say apply_twice(sub ($x) { return $x + 3; }, 4);
say apply_twice(sub ($x) { return $x * 2; }, 3);
