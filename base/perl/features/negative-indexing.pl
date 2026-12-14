use v5.40;

sub tail_pair(@items) {
    return ($items[-1], $items[-2]);
}

say join(", ", tail_pair(10, 20, 30, 40, 50));
