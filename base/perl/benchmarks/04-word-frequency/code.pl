use strict;
use warnings;

sub word_frequency {
    my ($content, $top_n) = @_;
    $content = '' unless defined $content;

    my %counts;
    my $total = 0;
    while ($content =~ /([A-Za-z]+)/g) {
        $counts{lc($1)}++;
        $total++;
    }

    my @sorted = sort { $counts{$b} <=> $counts{$a} || $a cmp $b } keys %counts;
    my $limit = $top_n < @sorted ? $top_n : scalar(@sorted);
    my @top_entries;
    for (my $i = 0; $i < $limit; $i++) {
        my $w = $sorted[$i];
        push @top_entries, [$w, $counts{$w}];
    }

    return (\@top_entries, $total, scalar(@sorted));
}

1;
