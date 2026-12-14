sub divides(Int $divisor, Int $dividend --> Bool) {
    $dividend % $divisor == 0
}

say 3 [&divides] 12;
say 5 [&divides] 12;
