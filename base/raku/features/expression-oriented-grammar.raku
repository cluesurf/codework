sub parity(Int $value --> Str) {
    my Str $label := do if $value %% 2 {
        'even'
    } else {
        'odd'
    };
    $label
}

say parity(4);
say parity(7);
