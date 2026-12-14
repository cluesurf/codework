sub manhattan(% (:$x, :$y) --> Numeric) {
    abs($x) + abs($y)
}

say manhattan(%(x => -3, y => 4));
say manhattan(%(x => 0, y => 5));
