my Int $base = 10;

sub addBase(Int $x --> Int) {
    $x + $base
}

sub invoke-from-caller(--> Int) {
    my Int $base = 100;
    addBase(5)
}

say invoke-from-caller();
