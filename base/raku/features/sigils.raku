sub summarizeSigils(--> Int) {
    my $count = 2;
    my @scores = 10, 20;
    my %meta = active => 1;
    $count + @scores.elems + (%meta<active> - 1)
}

say summarizeSigils();
