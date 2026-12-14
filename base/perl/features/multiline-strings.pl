use v5.40;

my $address = 'Line 1
Line 2';

my @lines = split /\n/, $address;
say scalar(@lines);
say $address;
