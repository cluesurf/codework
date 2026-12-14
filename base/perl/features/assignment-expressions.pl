use v5.40;

sub count_long_words(@words) {
    my $count = 0;
    for my $word (@words) {
        if ((my $word_length = length($word)) > 3) {
            $count += 1;
        }
    }
    return $count;
}

say count_long_words("cat", "apple", "dog", "banana");
say count_long_words("a", "to", "be");
