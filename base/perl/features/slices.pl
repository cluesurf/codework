use v5.40;

my @items = (10, 20, 30, 40, 50);

my $total = 0;
for my $element (@items[1 .. 3]) {
    $total += $element;
}

say $total;
