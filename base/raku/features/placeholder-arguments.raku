my &increment  = * + 1;
my &difference = * - *;

my @incremented = (1, 2, 3).map(&increment);
say @incremented.raku;
say difference(10, 4);
