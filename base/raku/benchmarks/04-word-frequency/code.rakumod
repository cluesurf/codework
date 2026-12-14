unit module code;

sub count-words(Str:D $text, Int:D $top-count) is export {
    my %counts;
    my $total-words = 0;

    for $text.comb(/<[A..Za..z]>+/) -> $word {
        %counts{$word.lc}++;
        $total-words++;
    }

    my @sorted = %counts.pairs.sort({ -$_.value, $_.key });
    my $unique-words = @sorted.elems;
    my $limit = min($top-count, $unique-words);
    (@sorted[^$limit], $total-words, $unique-words)
}
