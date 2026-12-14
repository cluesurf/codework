multi sub area(% (:$kind where 'circle', :$radius) --> Numeric) {
    3 * $radius * $radius
}

multi sub area(% (:$kind where 'square', :$side) --> Numeric) {
    $side * $side
}

say area(%(kind => 'circle', radius => 2));
say area(%(kind => 'square', side => 5));
