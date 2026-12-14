sub total-chars(@words --> Int) {
    my Int $total = 0;
    for @words -> $word {
        $total += $word.chars;
    }
    $total
}

say total-chars(<ant bear cat>);
say total-chars([]);
