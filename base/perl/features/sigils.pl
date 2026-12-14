use v5.40;

sub summarize_sigils() {
    my $count = 2;
    my @scores = (10, 20);
    my %meta = (active => 1);
    return $meta{active} ? $count + scalar(@scores) : 0;
}

say summarize_sigils();
