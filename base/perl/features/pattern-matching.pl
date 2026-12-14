use v5.40;
use List::Util qw(first);

sub classify_score($score) {
    my @cases = (
        [ sub ($value) { $value == 100 },                "perfect" ],
        [ sub ($value) { $value >= 80 && $value <= 99 }, "strong"  ],
        [ sub ($value) { $value >= 60 && $value <= 79 }, "passing" ],
        [ sub ($)      { true },                         "retry"   ],
    );
    my $matched = first { $_->[0]->($score) } @cases;
    return $matched->[1];
}

for my $score (100, 88, 65, 42) {
    say "$score -> ", classify_score($score);
}
