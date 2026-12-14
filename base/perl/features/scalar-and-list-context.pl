use v5.40;

my @items = ("a", "b", "c");

my @copy  = @items; # list context yields all elements
my $count = @items; # scalar context yields element count

say join(", ", @copy);
say $count;
