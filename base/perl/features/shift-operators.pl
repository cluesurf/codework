use v5.40;

my $left_shifted  = 3 << 2;
my $arith_shifted = do { use integer; -16 >> 2 };
my $logic_shifted = ((-16) & 0xFFFFFFFF) >> 2;

say $left_shifted;
say $arith_shifted;
say $logic_shifted;
