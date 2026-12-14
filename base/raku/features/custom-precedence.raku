sub infix:<+++>(Numeric $left, Numeric $right --> Numeric) is tighter(&infix:<+>) {
    $left * $right + 1
}

say 1 + 2 +++ 3;
say 2 +++ 3 + 1;
