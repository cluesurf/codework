use v5.40;

my $chained = 2 ** 3 ** 2; # right-associative: 2 ** (3 ** 2) = 512
my $power   = 3 ** 4;      # 81
my $negated = -2 ** 2;     # ** binds tighter than unary minus: -(2 ** 2) = -4

say $chained;
say $power;
say $negated;
