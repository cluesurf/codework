sub each(@items, &action) {
    for @items -> $item {
        action($item);
    }
}

sub find-negative(@numbers --> Int) {
    each(@numbers, -> $value {
        return $value if $value < 0;
    });
    0
}

say find-negative([4, -3, 9]);
say find-negative([4, 2, 9]);
