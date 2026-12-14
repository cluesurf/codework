sub postfix:<⊕>(@pair --> Numeric) {
    @pair[0] + @pair[1]
}

sub postfix:<⊗>(@pair --> Numeric) {
    @pair[0] * @pair[1]
}

sub computeScaled(Numeric $first, Numeric $second, Numeric $factor --> Numeric) {
    (($first, $second)⊕, $factor)⊗
}

say computeScaled(3, 4, 5);
say computeScaled(2, 6, 3);
