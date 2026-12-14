use v5.40;

my $atomic_abc  = "abc"  =~ /a(?>bc|b)c/ ? "match" : "no match";
my $normal_abc  = "abc"  =~ /a(bc|b)c/   ? "match" : "no match";
my $atomic_abcc = "abcc" =~ /a(?>bc|b)c/ ? "match" : "no match";

say $atomic_abc;
say $normal_abc;
say $atomic_abcc;
