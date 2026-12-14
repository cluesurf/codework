sub halvings(Int $value is copy --> Int) {
    my Int $steps = 0;
    while $value > 1 {
        $value div= 2;
        $steps += 1;
    }
    $steps
}

say halvings(16);
say halvings(1);
