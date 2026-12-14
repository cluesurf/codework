sub dynamicSequence {
    my $slot = 10;
    my Int $sum = $slot + 5;
    $slot = 'ten';
    my Int $length = $slot.chars;
    [$sum, $length]
}

say dynamicSequence().raku;
