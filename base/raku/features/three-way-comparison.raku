sub compare-pair(Numeric $left, Numeric $right --> Order) {
    $left <=> $right
}

my @results = compare-pair(3, 7), compare-pair(5, 5), compare-pair(9, 2);
say @results.join(', ');
say @results.map(*.Int).join(', ');
