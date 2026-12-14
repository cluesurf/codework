use v5.40;

sub update_score() {
    my $score = 10;
    $score = $score + 15;
    $score = 40;
    return $score;
}

say update_score();
