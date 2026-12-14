sub lineTotal(Int:D $unit-price, Int:D $quantity --> Int:D) {
    $unit-price * $quantity
}

say lineTotal(15, 3);
say lineTotal(8, 4);
# lineTotal('15', 3); # Type check failed: expected Int:D
