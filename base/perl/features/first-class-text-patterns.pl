use v5.40;

my $digits = qr/[0-9]+/;
my $pair   = qr/${digits}x${digits}/;

sub match_pair($subject) {
    return $subject =~ /($pair)/ ? $1 : "no match";
}

say match_pair("size 1920x1080");
say match_pair("size wide");
