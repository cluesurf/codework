sub sum-powers-below(Int $limit --> Int) {
    my Int $total = 0;
    loop (my Int $x = 1; $x < $limit; $x *= 2) {
        $total += $x;
    }
    $total
}

say sum-powers-below(100);
say sum-powers-below(10);
