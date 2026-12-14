use v5.40;

my $mask_a = 0b1100;
my $mask_b = 0b1010;
my $not_a  = (~$mask_a) & 0b1111;

say $mask_a & $mask_b;
say $mask_a | $mask_b;
say $mask_a ^ $mask_b;
say $not_a;
