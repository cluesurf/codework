sub sum-positive(@items --> Int) {
    my Int $total = 0;
    for @items -> $value {
        next if $value < 0;
        $total += $value;
    }
    $total
}

say sum-positive([3, -1, 4, -2, 5]);
say sum-positive([-5, -1]);
