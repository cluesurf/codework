sub clamp(Numeric $value, Numeric $low, Numeric $high --> Numeric) {
    if $value < $low {
        return $low;
    } elsif $value > $high {
        return $high;
    } else {
        return $value;
    }
}

say clamp(15, 0, 10);
say clamp(-3, 0, 10);
say clamp(7, 0, 10);
