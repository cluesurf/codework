sub update-score(--> Int) {
    my Int $score = 10;
    $score = $score + 15;
    $score = 40;
    $score
}

say update-score();
