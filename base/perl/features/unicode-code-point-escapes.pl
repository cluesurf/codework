use v5.40;
use utf8;
binmode STDOUT, ":encoding(UTF-8)";

my $badge = "\x{03BB} \x{1F680}";
my @scalars = map { sprintf("0x%04X", ord($_)) } split //, $badge;

say $badge;
say join(", ", @scalars);
