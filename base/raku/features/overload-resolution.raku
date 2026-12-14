multi sub describe(Int $value --> Str) {
    "int: $value"
}

multi sub describe(Str $value --> Str) {
    "text: $value"
}

multi sub describe(Int $first, Int $second --> Str) {
    "pair: {$first + $second}"
}

say describe(42);
say describe('hi');
say describe(3, 4);
