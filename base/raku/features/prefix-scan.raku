my @values          = 3, 1, 4, 1, 5;
my @running-sum     = [\+] @values;
my @running-product = [\*] 1, 2, 3, 4;

say @running-sum.raku;
say @running-product.raku;
