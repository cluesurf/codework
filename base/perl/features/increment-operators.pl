use v5.40;

my $counter = 5;
my $before  = $counter++;
my $after   = ++$counter;

say "before=$before after=$after counter=$counter";
