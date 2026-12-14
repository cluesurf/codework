sub addOne(Int $value --> Int) { $value + 1 }
sub square(Int $value --> Int) { $value * $value }

sub applyAll(@operations, Int $initial --> Int) {
    my Int $current = $initial;
    for @operations -> &operation {
        $current = operation($current);
    }
    $current
}

say applyAll([&addOne, &square], 3);
