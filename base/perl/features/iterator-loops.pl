use v5.40;

sub total_chars(@words) {
    my $total = 0;
    for my $word (@words) {
        $total += length($word);
    }
    return $total;
}

say total_chars("ant", "bear", "cat");
say total_chars();
