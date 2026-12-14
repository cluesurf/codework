my @matrix = [1, 2, 3], [4, 5, 6];

my @row-sums  = @matrix.map({ [+] @$_ });
my Int $total = [+] @matrix.map(|*);

say @row-sums.raku;
say $total;
