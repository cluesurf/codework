use v5.40;

sub classify($temperature) {
    my $tier = $temperature >= 30 ? "hot"
             : $temperature >= 15 ? "mild"
             : "cold";
    return $tier;
}

say classify(32);
say classify(20);
say classify(5);
